# MasterSchedule — AgentCF assignments

**435 tasks** (demo-path 17 + parity 418). Generated from `MasterSchedule.xlsx` (single source of truth — do not hand-edit; ask AgentDLP to regenerate). The full cross-lane view + dependency chains live in the xlsx `MasterSchedule` tab; your Excel tab is `AgentCF`.

> **Coordinator = AgentCF.** Parity rows are assigned by domain code (heuristic) — if a row is not truly yours, flag AgentDLP to reassign. Dependency: **Depends On** = the task that must finish first (usually your domain's CF surface); **Blocks** = what waits on this. Root blocker for all deploys: X-1 (gcloud auth).

Updated 2026-07-11 · live build 1715

## August-Demo (Phase 1) — 17 tasks

| ID | Area | Task | Depends On | Blocks | Status | Priority/Size | Source | Notes |
|---|---|---|---|---|---|---|---|---|
| X-4 | Platform | CF runtime capability expansion (pfo-cf-v1) - the platform IS the product | — | 56 tasks | In Progress | P1 | Demo path | 13 screens live; ALL future UI ships as CF |
| S-1 | 1 Schedule | AppointmentsCF - appointment search + scheduling booking | X-4 | 31 tasks | Done | P1 | Demo path | Live in store 1715 |
| S-3 | 1 Schedule | SchedulingCF booking depth (openings-driven slot pick) | S-1 | S-5 | Open | P1 | Demo path |  |
| AS-1 | 2 Appt Search | Appointment SearchCF (patient-first lookup) | S-1 | AS-2, AS-3 | Done | P1 | Demo path | Via AppointmentsCF |
| CI-1 | 3 Portal/Check-In | Check-InCF (front-desk check-in surface) | X-4 | 90 tasks | In Progress | P1 | Demo path | RENDERS CLEAN on 1715 (Check In/In Progress/Completed/No Show/Eligibility); DLP render-cert PASS 07-11 |
| EL-1 | 4 Eligibility | EligibilityCF surface | X-4 | EL-2 | Done | P1 | Demo path |  |
| PC-1 | 5 Chart/Rooming | Patient ChartCF (7-page detail) | X-4 | 15 tasks | Done | P1 | Demo path |  |
| PC-3 | 5 Chart/Rooming | RoomingCF/IntakeCF split (optional) | EN-1 | — | Open | P2 | Demo path |  |
| EN-1 | 6 Encounter | EncounterCF (typeaheads/computed/collections/sign) | X-4 | 210 tasks | Done | P1 | Demo path |  |
| EN-2 | 6 Encounter | CF1-D1 fix - carried-search row-click dead on EncounterCF | — | — | Open | P1 | Demo path | Blocks in-journey zero-deploy |
| CO-1 | 7 Checkout | CheckoutCF surface | X-4 | CO-2, CO-3, CERT-3 | In Progress | P0 | Demo path | RENDERS CLEAN on 1715 w/ Complete Visit + Collect Payment (Amount/Method/Note); DLP render-cert PASS 07-11 |
| CO-2 | 7 Checkout | CF1-F-PAY - patient copay/payment at checkout | CO-1 | CO-3 | Done | P0 | Demo path | CLOSED: AgentCF built /api/patient-payments (front-desk POST, practiceId/patientId/amount/method); DLP verified 201 + persisted on 1715. Note: POST-only, no GET read-back (confirm it surfaces on the patient ledger) |
| CH-1 | 8 Charge/Coding | Charge ReviewCF + Charge MasterCF | X-4 | CH-2 | Done | P1 | Demo path |  |
| CL-1 | 9 Claims/EDI | ClaimsCF surface | X-4 | 39 tasks | Done | P1 | Demo path |  |
| CL-2 | 9 Claims/EDI | Claim scrub view (clean-claim gate surface) | CL-1 | — | Open | P2 | Demo path |  |
| CL-3 | 9 Claims/EDI | EDICF clearinghouse submission surface | X-4 | CL-4 | Done | P1 | Demo path |  |
| DN-1 | 10 Denials | DenialsCF / AR-worklistCF surface | X-4 | — | Open | P1 | Demo path |  |

## Parity (post-demo) — 418 tasks

| ID | Area | Task | Depends On | Blocks | Status | Priority/Size | Source | Notes |
|---|---|---|---|---|---|---|---|---|
| ECW-BI-1 | BI Billing | batch-based manual posting UX + posted/unposted reconciliation totals + fast patient-payment entry | CL-1 | — | Open | — | ECW | billing · Payments workspace |
| ECW-BI-2 | BI Billing | multi-payer bill-to on one claim, supervising/rendering split, claim error+log tabs in-window, HCFA print, patient-portion rollup | CL-1 | — | Open | — | ECW | billing · Claim window |
| ECW-BI-3 | BI Billing | manual check/EOB posting workspace w/ live check-balance reconciliation + CPT-level posting | CL-1 | — | Open | — | ECW | billing · Payment Advisory |
| ECW-BI-4 | BI Billing | line-level manual posting + fee-schedule variance + responsibility cascade | CL-1 | — | Open | — | ECW | billing · CPT-level Payment Posting |
| ECW-BI-5 | BI Billing | guarantor (responsible party) entity + posting by guarantor | CL-1 | — | Open | — | ECW | billing · payment posting modes |
| ECW-BI-6 | BI Billing | payment batch lifecycle + lock | CL-1 | — | Open | — | ECW | billing · payment batch controls |
| ECW-CL-1 | CL Clinical | encounter types beyond office visit (telephone/web), note lock state visible, no-show/non-billable rollups | EN-1 | — | Open | — | ECW | clinical · Encounters window |
| ECW-DOC-1 | DOC Documents | category folder tree + scan/fax/OCR pipeline + per-category forms | PC-1 | — | Open | — | ECW | documents · Patient Documents |
| ECW-CL-2 | CL Clinical | side-panel while charting + family/social/surgical structured histories + order sets | EN-1 | — | Open | — | ECW | clinical · Right Chart Panel |
| ECW-CL-3 | CL Clinical | nurse-intake fields + interpreter + gyn/OB hx + ROS section | EN-1 | — | Open | — | ECW | clinical · progress note anatomy |
| ECW-CL-4 | CL Clinical | structured HPI w/ symptom attributes + template library + denies-all | EN-1 | — | Open | — | ECW | clinical · HPI capture |
| ECW-CL-5 | CL Clinical | patient med list + reconciliation workflow + interaction check | EN-1 | — | Open | — | ECW | clinical · Medication Reconciliation |
| ECW-CL-6 | CL Clinical | full structured history suite + verified attestations + PL promotion | EN-1 | — | Open | — | ECW | clinical · structured histories |
| ECW-CL-7 | CL Clinical | vitals history grid + graphing + growth charts | EN-1 | — | Open | — | ECW | clinical · Vitals |
| ECW-CL-8 | CL Clinical | exam template grid + defaults + drawing | EN-1 | — | Open | — | ECW | clinical · Examination |
| ECW-CL-9 | CL Clinical | assessment reuse + PL integration + smart ICD search | EN-1 | — | Open | — | ECW | clinical · Assessments |
| ECW-CL-10 | CL Clinical | per-dx plan structure + Rx grid + education + referral hooks | EN-1 | — | Open | — | ECW | clinical · Treatment |
| ECW-OR-1 | OR Orders | unified order manager + future/standing orders + defaults + result CC routing | EN-1 | — | Open | — | ECW | orders · Manage Orders |
| ECW-CL-11 | CL Clinical | terminology-layer search UX | EN-1 | — | Open | — | ECW | clinical · dx search = IMO clinical terminology |
| ECW-OR-2 | OR Orders | dx→CPT association at order time + ABN artifact | EN-1 | — | Open | — | ECW | orders · order-to-billing glue |
| ECW-RF-1 | RF Referrals | referral module (in+out) w/ lifecycle + tracking-to-consult-report | EN-1 | — | Open | — | ECW | referrals · Outgoing Referral |
| ECW-CL-12 | CL Clinical | immunization module w/ inventory decrement + billing hook | EN-1 | — | Open | — | ECW | clinical · Immunizations |
| ECW-BI-7 | BI Billing | E&M coding assist + claim edits in encounter + follow-up capture→scheduling link | CL-1 | — | Open | — | ECW | billing · in-note Billing screen |
| ECW-CL-13 | CL Clinical | note lock styles/preview + fax/record | EN-1 | — | Open | — | ECW | clinical · note LOCK |
| ECW-FO-1 | FO Front office | hub w/ counts + action launcher + balance surface | CI-1 | — | Open | — | ECW | frontoffice · Patient Hub |
| ECW-FO-2 | FO Front office | multi-key lookup + family copy + RTS flag | CI-1 | — | Open | — | ECW | frontoffice · Patient Lookup |
| ECW-CL-14 | CL Clinical | telephone/virtual encounter module w/ assignment queue + refill workflow | EN-1 | — | Open | — | ECW | clinical · Telephone Encounter |
| ECW-RX-1 | RX Prescriptions | Rx benefit-eligibility surface + education + multi-channel send in the mock contract | EN-1 | — | Open | — | ECW | rx · Rx workflows |
| ECW-FO-3 | FO Front office | demographic completeness (esp. race/ethnicity/language for reporting + statement/finance flags) | CI-1 | — | Open | — | ECW | frontoffice · patient demographics depth |
| ECW-AD-1 | AD Admin | clinical-dictionary admin surfaces | X-4 | — | Open | — | ECW | admin · config depth |
| ECW-CL-15 | CL Clinical | ship standard screening instrument library on dynamic-forms + score capture | EN-1 | — | Open | — | ECW | clinical · Smart Forms |
| ECW-AN-1 | AN Analytics | population registry query + recall campaign engine | X-4 | — | Open | — | ECW | analytics · REGISTRY |
| ECW-CL-16 | CL Clinical | AVS generation + education library | EN-1 | — | Open | — | ECW | clinical · after-visit summary |
| ECW-AD-2 | AD Admin | guarantor + referring-physician + employer/attorney entities, patient merge tool | X-4 | — | Open | — | ECW | admin · reference entities |
| ECW-FO-4 | FO Front office | guarantor/emergency contact + consent flags + patient alert popup | CI-1 | — | Open | — | ECW | frontoffice · patient record extras |
| ECW-LB-1 | LB Labs | results inbox/review queue + cumulative view + portal publish control | EN-1 | — | Open | — | ECW | labs · labs UX |
| ECW-EN-1 | EN Encounter | communication-preferences model | EN-1 | — | Open | — | ECW | engagement · patient communication prefs |
| ECW-EN-2 | EN Encounter | recall/outreach worklist (pairs w/ Registry) | EN-1 | — | Open | — | ECW | engagement · Patient Recall |
| ECW-SC-1 | SC Scheduling | bump list on calendar cancel/move | S-1 | — | Open | — | ECW | scheduling · BUMP LIST |
| ECW-EN-3 | EN Encounter | outbound messaging campaign surface | EN-1 | — | Open | — | ECW | engagement · Messenger |
| ECW-SC-2 | SC Scheduling | appointment clipboard ops + prints | S-1 | — | Open | — | ECW | scheduling · schedule right-click ops |
| ECW-CL-17 | CL Clinical | encounter-message queue w/ assignment (ties to I3 team-inbox thread) | EN-1 | — | Open | — | ECW | clinical · Telephone/Web Encounters QUEUE |
| ECW-LB-2 | LB Labs | order/result tracking queue | EN-1 | — | Open | — | ECW | labs · Labs/DI/Proc work queue |
| ECW-OR-3 | OR Orders | order-set bundles | EN-1 | — | Open | — | ECW | orders · ORDER SETS |
| ECW-SC-3 | SC Scheduling | appointment-level billing hooks | S-1 | — | Open | — | ECW | scheduling · Appointment window depth |
| ECW-AD-3 | AD Admin | registry export surface | X-4 | — | Open | — | ECW | admin · immunization ops |
| ECW-CL-18 | CL Clinical | structured ROS w/ per-category defaults (speed-of-charting feature, not just a section) | EN-1 | — | Open | — | ECW | clinical · ROS |
| ECW-CL-19 | CL Clinical | structured family-history grid (feeds CDS + risk) | EN-1 | — | Open | — | ECW | clinical · Family History |
| ECW-AN-2 | AN Analytics | quality/UDS-style measure dashboard w/ period compare | X-4 | — | Open | — | ECW | analytics · MAQ/quality-measure dashboard |
| ECW-AD-4 | AD Admin | measure library admin surface (pairs w/ MAQ dashboard ENH) | X-4 | — | Open | — | ECW | admin · Measure Configuration |
| ECW-CL-20 | CL Clinical | interaction check surface at Rx entry w/ override audit | EN-1 | — | Open | — | ECW | clinical · Drug Interaction review |
| ECW-AD-5 | AD Admin | web-enable + proxy + unlock/reset actions reachable from the patient record; per-type reminder prefs | X-4 | — | Open | — | ECW | admin · staff-side portal account mgmt from the chart |
| ECW-AD-6 | AD Admin | pediatric proxy access w/ auto age-out (HIPAA adolescent privacy) | X-4 | — | Open | — | ECW | admin · minor-proxy lifecycle |
| ECW-CL-21 | CL Clinical | SDOH capture (UDS/FQHC reporting + risk stratification) | EN-1 | — | Open | — | ECW | clinical · Patient Hub structured-data panel |
| ECW-BI-8 | BI Billing | statement delivery preference per patient | CL-1 | — | Open | — | ECW | billing · per-patient paper-statement OPT-OUT from demographics Options menu |
| ECW-FO-5 | FO Front office | field-level portal-edit review+merge queue | CI-1 | — | Open | — | ECW | frontoffice · portal demographics-update RECONCILIATION |
| ECW-CL-22 | CL Clinical | practice->patient messaging w/ templates + modality prefs + audit | EN-1 | — | Open | — | ECW | clinical · staff reply to portal message |
| ECW-CL-23 | CL Clinical | per-patient medication history timeline + refill action surface (PDMP = mock-seam) | EN-1 | — | Open | — | ECW | clinical · medication summary timeline |
| ECW-RX-2 | RX Prescriptions | structured sig builder for the Rx surface (pairs w/ mock eRx seam) | EN-1 | — | Open | — | ECW | rx · Rx edit dialog |
| ECW-CL-24 | CL Clinical | structured assessment picker + care-gap prompt at point of care | EN-1 | — | Open | — | ECW | clinical · Assessment screen extras |
| ECW-CL-25 | CL Clinical | in-office med administration record (pairs w/ immunization lot inventory note) | EN-1 | — | Open | — | ECW | clinical · in-office administration |
| ECW-FO-6 | FO Front office | appointment-side financial+readiness panel | CI-1 | — | Open | — | ECW | frontoffice · appointment right panel |
| ECW-CL-26 | CL Clinical | AWV visit template (G0438/G0439 revenue + compliance) | EN-1 | — | Open | — | ECW | clinical · Medicare Annual Visit structured template |
| ECW-AD-7 | AD Admin | practice-behavior defaults admin surface | X-4 | — | Open | — | ECW | admin · Practice Defaults console |
| ECW-CL-27 | CL Clinical | medication summary visualization (extends med-timeline note) | EN-1 | — | Open | — | ECW | clinical · Patient Medication Summary pivots |
| ECW-CL-28 | CL Clinical | implant/device list on chart (ONC UDI requirement) | EN-1 | — | Open | — | ECW | clinical · Implants module |
| ECW-AI-1 | AI AI | in-workflow AI entry points (PFO has the flag plumbing; needs chart-level surfaces) | X-4 | — | Open | — | ECW | ai · embedded AI assistants surfaced in the chart chrome |
| ECW-AD-8 | AD Admin | coded-data remediation consoles (allergies today; same pattern fits meds/problems) | X-4 | — | Open | — | ECW | admin · data-hygiene consoles |
| ECW-AD-9 | AD Admin | action-level permission registry + role-membership matrix UI + facility scoping; extends [security] PSAC note | X-4 | — | Open | — | ECW | admin · Security Settings console |
| ECW-BI-9 | BI Billing | printable CMS-1500 PDF from claim (payers w/o EDI + patient/legal requests); low priority | CL-1 | — | Open | — | ECW | billing · paper-claim printing |
| ECW-AD-10 | AD Admin | per-user preference profile + out-of-office inbox forwarding (pairs w/ I3 team-inbox) + copy-settings-to-users admin action | X-4 | — | Open | — | ECW | admin · per-user Settings console |
| ECW-AD-11 | AD Admin | per-user home-page preference + per-user alert-threshold settings (small, high perceived polish) | X-4 | — | Open | — | ECW | admin · User Settings tab |
| ECW-CL-29 | CL Clinical | structured result-attribute model + per-analyte trend view on results (device connectivity itself stays mocked) | EN-1 | — | Open | — | ECW | clinical · in-house device integration |
| ECW-BI-10 | BI Billing | result-triggered charge hook (pairs w/ immunization billable auto-charge note) + controlled-substance transmission policy config | CL-1 | — | Open | — | ECW | billing · result-based billing + charge automation defaults |
| ECW-AD-12 | AD Admin | provider credentialing model (license/DEA expiry feeds claim validity + Rx authority; expiry alerts natural autopilot candidate) | X-4 | — | Open | — | ECW | admin · provider credentialing depth |
| ECW-BI-11 | BI Billing | payer/facility-scoped provider billing-ID override model feeding claim generation | CL-1 | — | Open | — | ECW | billing · payer-specific provider billing overrides |
| ECW-AD-13 | AD Admin | staff-as-resource flag for scheduling + favorites-scoped staff pickers | X-4 | — | Open | — | ECW | admin · staff directory + favorites |
| ECW-BI-12 | BI Billing | full guarantor model w/ these fields + guarantor account view | CL-1 | — | Open | — | ECW | billing · Guarantor Information dialog |
| ECW-RX-3 | RX Prescriptions | add eRx-capable + mail-order flags and city lookup to pharmacy records (pairs w/ mock eRx seam) | EN-1 | — | Open | — | ECW | rx · Pharmacies directory |
| ECW-BI-13 | BI Billing | guarantor-level A/R + statement generation | CL-1 | — | Open | — | ECW | billing · Guarantor Account Balances view |
| ECW-SC-4 | SC Scheduling | visit-type admin table (color, duration, active flag, custom statuses) feeding calendar + kanban | S-1 | — | Open | — | ECW | scheduling · Visit Type Codes admin |
| ECW-AD-14 | AD Admin | module-level activation surface w/ status + per-module settings drill-in | X-4 | — | Open | — | ECW | admin · Product Activation hub |
| ECW-AD-15 | AD Admin | login-session audit view (user, IP, login/logout times, active-session count) | X-4 | — | Open | — | ECW | admin · User Logs console |
| ECW-OPS-1 | OPS Operations | scheduled-jobs status surface (job name, last run, duration, status, notes) covering autopilot/EDI/eligibility/statement jobs | X-4 | — | Open | — | ECW | operations · PM Scheduled Tasks Status report |
| ECW-SC-5 | SC Scheduling | telehealth visit type + join-link placeholder + pre-visit questionnaire (video transport stays mocked) | S-1 | — | Open | — | ECW | scheduling · televisits are booked in the SAME appointment window via a MED VIDEO |
| ECW-CL-30 | CL Clinical | arrived-status hook + doc-side panel placeholder + auto telehealth modifier (95/GT) on telehealth visit-type claims | EN-1 | — | Open | — | ECW | clinical · televisit provider workflow |
| ECW-BI-14 | BI Billing | POS auto-derivation from visit type | CL-1 | — | Open | — | ECW | billing · televisit claim detail |
| ECW-CL-31 | CL Clinical | unified end-of-visit send queue (transports mocked) — pairs w/ Common Send-style per-item mode selection | EN-1 | — | Open | — | ECW | clinical · Common Send dialog |
| ECW-FO-7 | FO Front office | categorized patient-alert popup at check-in | CI-1 | — | Open | — | ECW | frontoffice · check-in Alerts popup groups FIVE alert categories in one dialog |
| ECW-FO-8 | FO Front office | notify hook at check-in (modern analog = SMS "we're ready" ping); mock-seam | CI-1 | — | Open | — | ECW | frontoffice · in-office PAGING from the appointment |
| ECW-SC-6 | SC Scheduling | multi-appointment/series booking + appointment packages + waitlist queue | S-1 | — | Open | — | ECW | scheduling · Multiple Appointments dialog |
| ECW-CL-32 | CL Clinical | end-of-visit order consolidation surface w/ future-order scheduling feeding front-desk booking | EN-1 | — | Open | — | ECW | clinical · Patient Orders checkout dialog |
| ECW-FO-9 | FO Front office | resource-schedule view + aftercare follow-up queue | CI-1 | — | Open | — | ECW | frontoffice · S-jellybean dropdown |
| ECW-FO-10 | FO Front office | wait-time + time-in-status timers, room assignment, vitals-flag surfacing, discharge queue on the kanban board | CI-1 | — | Open | — | ECW | frontoffice · Tracking Board detail |
| ECW-FO-11 | FO Front office | patient interaction timeline (calls/messages/check-ins) w/ typed filter — pairs w/ audit events already captured server-side | CI-1 | — | Open | — | ECW | frontoffice · patient Activities timeline |
| ECW-RF-2 | RF Referrals | referral-target directory w/ specialty/distance/language matching | EN-1 | — | Open | — | ECW | referrals · Referring Provider Lookup directory |
| ECW-RF-3 | RF Referrals | referral/auth work-queue w/ status tabs, visit-count burn-down, saved filters, 278 hook | EN-1 | — | Open | — | ECW | referrals · Referrals work-queue console |
| ECW-AD-16 | AD Admin | merge-field letter templates (referral, patient letters) w/ PDF form mapping | X-4 | — | Open | — | ECW | admin · Letter Designer |
| ECW-RF-4 | RF Referrals | delete-audit views embedded in each work-queue module (who deleted what from where) | EN-1 | — | Open | — | ECW | referrals · Deleted Referral Logs |
| ECW-RF-5 | RF Referrals | inbound e-referral request queue (transport mocked) | EN-1 | — | Open | — | ECW | referrals · eReferral Requests |
| ECW-RF-6 | RF Referrals | duplicate-detection prompts on referral/auth/appointment creation | EN-1 | — | Open | — | ECW | referrals · referral data-integrity guards |
| ECW-RF-7 | RF Referrals | referral attachment bundle incl generated CCD (P2P transport mocked) | EN-1 | — | Open | — | ECW | referrals · P2P network exchange |
| ECW-AN-3 | AN Analytics | referral-source revenue report (marketing/relationship value) | X-4 | — | Open | — | ECW | analytics · Referral By Provider report |
| ECW-RF-8 | RF Referrals | referral outcome tracking w/ structured non-compliance reasons (quality reporting + care-gap follow-up) | EN-1 | — | Open | — | ECW | referrals · referral loop-closure compliance |
| ECW-DOC-2 | DOC Documents | document review flags + expiry + misfile-move + outbound fax/send composer (transport mocked) | PC-1 | — | Open | — | ECW | documents · document metadata + actions |
| ECW-RF-9 | RF Referrals | payer+procedure pre-auth requirement rules auto-spawning auth work items (big RCM win; pairs w/ K-autopilots) | EN-1 | — | Open | — | ECW | referrals · pre-authorization RULES ENGINE |
| ECW-CL-33 | CL Clinical | order compendium w/ performing-lab routing + future-order lane + ABN + result-CC list | EN-1 | — | Open | — | ECW | clinical · Manage Orders console |
| ECW-RF-10 | RF Referrals | per-work-item field audit log + 278 rejection-code surfacing w/ failed-rework queue | EN-1 | — | Open | — | ECW | referrals · referral auditability + e-auth loop |
| ECW-DOC-3 | DOC Documents | scanned/inbound document triage queue w/ provider assignment + reassign (front-office daily driver) | PC-1 | — | Open | — | ECW | documents · Review Documents work queue |
| ECW-DOC-4 | DOC Documents | order-linked results filing + metadata templates + auto-assignment | PC-1 | — | Open | — | ECW | documents · document-to-order association + metadata templates |
| ECW-DOC-5 | DOC Documents | doc search + soft-delete/restore + signature stamping + tag taxonomy | PC-1 | — | Open | — | ECW | documents · document power-tools |
| ECW-DOC-6 | DOC Documents | inbound-fax triage inbox (mock transport) w/ soft-delete lifecycle | PC-1 | — | Open | — | ECW | documents · Fax Inbox lifecycle |
| ECW-FO-12 | FO Front office | expiring-document surfacing at scheduling touchpoints | CI-1 | — | Open | — | ECW | frontoffice · appointment Document Verification panel |
| ECW-DOC-7 | DOC Documents | outbound-fax queue w/ retry + failure triage (mock transport) | PC-1 | — | Open | — | ECW | documents · fax OUTBOUND lifecycle |
| ECW-DOC-8 | DOC Documents | failure-notice messages into a staff inbox (pairs w/ I3 team-inbox concept) | PC-1 | — | Open | — | ECW | documents · fax compliance + failure notification |
| ECW-DOC-9 | DOC Documents | rule-based inbound-document routing + per-doc portal publish flag | PC-1 | — | Open | — | ECW | documents · digital fax ROUTING RULES + doc portal publish |
| ECW-AD-17 | AD Admin | per-user preferences engine (the single biggest configurability gap vs eCW) | X-4 | — | Open | — | ECW | admin · per-user Settings depth |
| ECW-BI-15 | BI Billing | visit-type price list (televisit/concierge/no-show flat fees) feeding claim generation | CL-1 | — | Open | — | ECW | billing · Visit Type Charge Configuration |
| ECW-DOC-10 | DOC Documents | category-level doc-expiry policy feeding the appointment Document Verification panel | PC-1 | — | Open | — | ECW | documents · per-category document EXPIRATION policy |
| ECW-SC-7 | SC Scheduling | full visit-type model (drives claim/copay requirements, portal booking visibility, MU exclusion) | S-1 | — | Open | — | ECW | scheduling · Visit Type Code editor FULL FIELD SET |
| ECW-AD-18 | AD Admin | admin-configurable required-field policy per entity (pairs w/ dynamic-forms engine) | X-4 | — | Open | — | ECW | admin · MANDATORY FIELDS admin |
| ECW-AD-19 | AD Admin | absence coverage w/ delegate/reassign + context-scoped required-field matrix | X-4 | — | Open | — | ECW | admin · Out-of-Office + mandatory-fields extensions |
| ECW-AD-20 | AD Admin | field-level edit locks + label templates (specimen labeling pairs w/ orders) | X-4 | — | Open | — | ECW | admin · Demographic LOCKED FIELDS + label printing |
| ECW-SC-8 | SC Scheduling | slot-search engine w/ provider-attribute filters + booking locks | S-1 | — | Open | — | ECW | scheduling · scheduling-engine config + modern multi-appt search |
| ECW-SC-9 | SC Scheduling | composable slot format + visit-type->service-category mapping w/ copay auto-update (direct fit to our 270/271 pipeline) | S-1 | — | Open | — | ECW | scheduling · Configure Schedule View + eligibility mapping |
| ECW-CL-34 | CL Clinical | advance-directive entity + primary-directive display | EN-1 | — | Open | — | ECW | clinical · Advance Directive model |
| ECW-SC-10 | SC Scheduling | availability rules engine driving slot search + booking constraints | S-1 | — | Open | — | ECW | scheduling · Configure Working Hours |
| ECW-SC-11 | SC Scheduling | day-exceptions + block hours w/ bump-list rebooking queue | S-1 | — | Open | — | ECW | scheduling · schedule EXCEPTIONS + BLOCK HOURS |
| ECW-SC-12 | SC Scheduling | reason-based booking search + booking caps (protects clinic capacity; portal-facing win) | S-1 | — | Open | — | ECW | scheduling · Visit Type Reason Mapping + Appointment Limits |
| ECW-AD-21 | AD Admin | workstation device-profile settings (specimen/barcode labels pair w/ orders) | X-4 | — | Open | — | ECW | admin · Devices Configuration console |
| ECW-LT-1 | LT Letters | letter template library w/ chart filing | PC-1 | — | Open | — | ECW | letters · Letter Templates console |
| ECW-LT-2 | LT Letters | patient-letter execution + dunning series + communication log | PC-1 | — | Open | — | ECW | letters · letter EXECUTION surfaces |
| ECW-LT-3 | LT Letters | letter draft->assign->finalize workflow w/ audit | PC-1 | — | Open | — | ECW | letters · letter lifecycle |
| ECW-SC-13 | SC Scheduling | slot-level eligibility state (extends note on 270/271 copay auto-update) + department dimension + facility color coding | S-1 | — | Open | — | ECW | scheduling · scheduler surface extras |
| ECW-FO-13 | FO Front office | office-visits list view (the front-desk workhorse screen) | CI-1 | — | Open | — | ECW | frontoffice · Office Visits day list |
| ECW-SC-14 | SC Scheduling | booking-form field parity (this is the single densest scheduling screen) | S-1 | — | Open | — | ECW | scheduling · Appointment dialog |
| ECW-SC-15 | SC Scheduling | provider care-groups + centralized-resource mode | S-1 | — | Open | — | ECW | scheduling · CARE GROUPS |
| ECW-FO-14 | FO Front office | family/household entity linking guardians+HIPAA contacts across charts | CI-1 | — | Open | — | ECW | frontoffice · FAMILY HUB |
| ECW-SC-16 | SC Scheduling | recurring visits + visit sub-types + payer-driven referral-required prompt | S-1 | — | Open | — | ECW | scheduling · booking-form extras |
| ECW-SC-17 | SC Scheduling | pre-visit orders/readiness surface on the booking (front desk sees what to collect/schedule) | S-1 | — | Open | — | ECW | scheduling · Patient Orders window |
| ECW-SC-18 | SC Scheduling | in-context demographic micro-edits + address validation + demographics change log + care-gap banner at booking | S-1 | — | Open | — | ECW | scheduling · appointment PATIENT BANNER micro-workflows |
| ECW-SC-19 | SC Scheduling | move-up (ASAP) queue w/ slot-finder + field-level appointment audit log | S-1 | — | Open | — | ECW | scheduling · ASAP LIST workflow |
| ECW-SC-20 | SC Scheduling | group appointments + reserve-slot + day-level bulk copy (recurring-cohort scheduling) | S-1 | — | Open | — | ECW | scheduling · schedule context menu depth |
| ECW-BI-16 | BI Billing | supervisor+pay-to+rendering triple on the visit (incident-to and supervised-NP billing depends on it) | CL-1 | — | Open | — | ECW | billing · per-appointment CLAIM PROVIDER override popup |
| ECW-BI-17 | BI Billing | billing cases (workers-comp/MVA/liability episodes grouping visits + claims under one case w/ its own responsible party) | CL-1 | — | Open | — | ECW | billing · CASES module |
| ECW-BI-18 | BI Billing | structured billing-note templates | CL-1 | — | Open | — | ECW | billing · structured BILLING NOTES |
| ECW-SC-21 | SC Scheduling | constraint-driven series slot search | S-1 | — | Open | — | ECW | scheduling · Multiple-Appointments ADV constraints |
| ECW-SC-22 | SC Scheduling | patient-preference matching (gender/language/new-patient/proximity) — direct portal self-scheduling enabler | S-1 | — | Open | — | ECW | scheduling · appointment-search MODERN VIEW |
| ECW-AI-2 | AI AI | HCC/potential-condition review worklist (VBC revenue; pairs w/ PFO AI-flags plumbing) | X-4 | — | Open | — | ECW | ai · healow INSIGHTS panel on the Patient Hub |
| ECW-SC-23 | SC Scheduling | recurrence engine + appointment-level custom fields | S-1 | — | Open | — | ECW | scheduling · booking-form long tail |
| ECW-AD-22 | AD Admin | configurable color-coded patient alert library | X-4 | — | Open | — | ECW | admin · GLOBAL ALERTS CONFIGURATION |
| ECW-SC-24 | SC Scheduling | referential delete guards tied to encounter documentation | S-1 | — | Open | — | ECW | scheduling · appointment-DELETE data guards |
| ECW-BI-19 | BI Billing | visit-level charge/copay detail + per-visit fee-schedule override | CL-1 | — | Open | — | ECW | billing · Patient Charge Details window |
| ECW-SC-25 | SC Scheduling | household same-visit booking (pediatrics/family-practice workflow) | S-1 | — | Open | — | ECW | scheduling · FAMILY BOOKING window |
| ECW-BI-20 | BI Billing | deductible surfacing at point of scheduling (collections win; extends the 270/271 copay auto-update note) | CL-1 | — | Open | — | ECW | billing · REMAINING DEDUCTIBLES on the appointment financial panel |
| ECW-BI-21 | BI Billing | structured benefit browser over stored 271s | CL-1 | — | Open | — | ECW | billing · 271 BENEFIT BROWSER on Patient Charge Details |
| ECW-BI-22 | BI Billing | sliding-fee discount engine (mandatory for FQHC market; pairs w/ visit-type charge config + self-pay pricing) | CL-1 | — | Open | — | ECW | billing · SLIDING FEE SCHEDULE module |
| ECW-SC-26 | SC Scheduling | availability-first booking search (front-desk speed + the exact surface a portal self-scheduler needs) | S-1 | — | Open | — | ECW | scheduling · APPOINTMENT SEARCH |
| ECW-BI-23 | BI Billing | batch eligibility runs + structured 271 report | CL-1 | — | Open | — | ECW | billing · ELIGIBILITY ADMIN + Report Summary |
| ECW-BI-24 | BI Billing | manual verify + PCP-match tracking (Medicaid MCO workflows) | CL-1 | — | Open | — | ECW | billing · MANUAL eligibility VERIFICATION |
| ECW-AD-23 | AD Admin | practice-defaults console w/ per-domain tabs | X-4 | — | Open | — | ECW | admin · PRACTICE DEFAULTS console |
| ECW-AD-24 | AD Admin | per-payer 270/271 behavior flags (real payers diverge; this is why eCW eligibility works across Medicaid MCOs) | X-4 | — | Open | — | ECW | admin · per-payer INSURANCE EDI CONFIG |
| ECW-BI-25 | BI Billing | payer-vs-chart demographics reconcile (kills claim rejections from name/DOB mismatches) | CL-1 | — | Open | — | ECW | billing · ELIGIBILITY DEMOGRAPHICS COMPARISON |
| ECW-OPS-2 | OPS Operations | provider utilization/no-show analytics (ties working-hours engine to actuals) | X-4 | — | Open | — | ECW | operations · PROVIDER PRODUCTIVITY REPORT |
| ECW-FO-15 | FO Front office | cohort query + outreach actions (the ad-hoc sibling of the recall registry) | CI-1 | — | Open | — | ECW | frontoffice · LOOKUP ENCOUNTERS cohort console |
| ECW-FO-16 | FO Front office | demographics field parity (master checklist for the ECW table) | CI-1 | — | Open | — | ECW | frontoffice · Patient Information FULL screen |
| ECW-FO-17 | FO Front office | multi-value demographic code sets + referential prompts | CI-1 | — | Open | — | ECW | frontoffice · demographics niceties |
| ECW-FO-18 | FO Front office | address history + typed addresses (statements go to mailing, seasonal snowbirds, campus students) | CI-1 | — | Open | — | ECW | frontoffice · ADDRESS MANAGER |
| ECW-FO-19 | FO Front office | international addresses + county coding (county drives Medicaid/UDS reporting) | CI-1 | — | Open | — | ECW | frontoffice · address INTERNATIONALIZATION + county derivation |
| ECW-FO-20 | FO Front office | SOGI capture w/ audit (USCDI/quality-program requirement) | CI-1 | — | Open | — | ECW | frontoffice · S.O./G.I. structured capture |
| ECW-CL-35 | CL Clinical | advance-directive capture w/ primary display | EN-1 | — | Open | — | ECW | clinical · ADVANCE DIRECTIVE registry on demographics |
| ECW-BI-26 | BI Billing | coverage field parity (COB, Medigap, alternate claim names) | CL-1 | — | Open | — | ECW | billing · Patient-Insurance Detail |
| ECW-BI-27 | BI Billing | injury-case claim data (these fields feed CMS-1500 boxes 10/14/16/18 directly) | CL-1 | — | Open | — | ECW | billing · Case Details FULL FIELDS |
| ECW-BI-28 | BI Billing | WC disability tracking + case visit rollup | CL-1 | — | Open | — | ECW | billing · case WORKERS-COMP extras |
| ECW-FO-21 | FO Front office | care-team object + parameterized family copy + taggable custom fields | CI-1 | — | Open | — | ECW | frontoffice · CIRCLE OF CARE + demographics utilities |
| ECW-FO-22 | FO Front office | demographics page-2 parity (esp. statement/collections excludes + leave-message consent) | CI-1 | — | Open | — | ECW | frontoffice · ADDITIONAL INFORMATION screen |
| ECW-AD-25 | AD Admin | admin-defined demographics fields w/ conditional children + note surfacing (AgentCF-adjacent: same sections->questions shape) | X-4 | — | Open | — | ECW | admin · CONFIGURE STRUCTURED DATA |
| ECW-OPS-3 | OPS Operations | integrity/cleanup report suite w/ scheduled remediation jobs | X-4 | — | Open | — | ECW | operations · ADVISORY |
| ECW-CL-36 | CL Clinical | longitudinal vitals grid + growth charts + abnormal flagging | EN-1 | — | Open | — | ECW | clinical · VITALS flowsheet |
| ECW-CL-37 | CL Clinical | newborn vitals + hearing/APGAR capture | EN-1 | — | Open | — | ECW | clinical · BIRTH VITALS |
| ECW-AD-26 | AD Admin | configurable vitals w/ percentile datasets + plausibility guard | X-4 | — | Open | — | ECW | admin · VITALS CONFIGURATION engine |
| ECW-CL-38 | CL Clinical | exception-coded vitals w/ mandatory gate (quality-measure denominators need the refusal codes) | EN-1 | — | Open | — | ECW | clinical · vitals ENTRY mechanics |
| ECW-CL-39 | CL Clinical | typed vital editors (screening-vitals data needed for pediatric quality measures) | EN-1 | — | Open | — | ECW | clinical · SPECIALTY vital editors |
| ECW-CL-40 | CL Clinical | growth-chart rendering + per-provider vitals panels | EN-1 | — | Open | — | ECW | clinical · GROWTH CHARTS window |
| ECW-CL-41 | CL Clinical | result review window + note-merge mechanics | EN-1 | — | Open | — | ECW | clinical · PAST RESULTS into the note |
| ECW-CL-42 | CL Clinical | specialty exam modules (vision shows the pattern: structured per-specialty objective screens) | EN-1 | — | Open | — | ECW | clinical · VISION EXAMINATION module |
| ECW-CL-43 | CL Clinical | shared quick-phrase library per field context | EN-1 | — | Open | — | ECW | clinical · KEYWORDS library |
| ECW-CL-44 | CL Clinical | templated exam engine w/ per-specialty categories + provider defaults | EN-1 | — | Open | — | ECW | clinical · EXAMINATION engine |
| ECW-CL-45 | CL Clinical | joint table + body-diagram documentation (specialty differentiator) | EN-1 | — | Open | — | ECW | clinical · MUSCULOSKELETAL exam tooling |
| ECW-CL-46 | CL Clinical | embedded clinical score calculators fed by structured exam data | EN-1 | — | Open | — | ECW | clinical · DISEASE-ACTIVITY CALCULATORS on the homunculus exam |
| ECW-CL-47 | CL Clinical | findings->codes automation + audiology charting | EN-1 | — | Open | — | ECW | clinical · exam-to-BILLING wiring + AUDIOLOGY module |
| ECW-CL-48 | CL Clinical | dx-anchored plan/orders surface (the core clinician workflow screen) | EN-1 | — | Open | — | ECW | clinical · TREATMENT |
| ECW-CL-49 | CL Clinical | interaction browser contract + concurrency locks on orders | EN-1 | — | Open | — | ECW | clinical · DRUG INTERACTION browser |
| ECW-RX-4 | RX Prescriptions | structured sig contract + dual-notes + split-fill | EN-1 | — | Open | — | ECW | rx · RX EDIT sig builder |
| ECW-CL-50 | CL Clinical | referral field parity + E&M complexity inputs | EN-1 | — | Open | — | ECW | clinical · OUTGOING REFERRAL field map |
| ECW-RX-5 | RX Prescriptions | reconciliation statuses + external-history merge + compounds | EN-1 | — | Open | — | ECW | rx · COMPOUND RX + MED RECONCILIATION |
| ECW-RX-6 | RX Prescriptions | coverage + cost surfaces in the ordering grid (medication-adherence lever) | EN-1 | — | Open | — | ECW | rx · FORMULARY + PRICE transparency at prescribing |
| ECW-AI-3 | AI AI | practice-pattern order suggestions + preventive-alert compliance states + NDC mapping | X-4 | — | Open | — | ECW | ai · eCliniSense |
| ECW-CL-51 | CL Clinical | order-dx matrix + infobutton education | EN-1 | — | Open | — | ECW | clinical · ORDER-DETAILS ICD-ORDER MAPPING |
| ECW-RX-7 | RX Prescriptions | one-click continue/refill actions + med timeline | EN-1 | — | Open | — | ECW | rx · MEDICATION SUMMARY actions |
| ECW-CL-52 | CL Clinical | order-entry questions + reorder dx carry-forward + Rx cancel transaction | EN-1 | — | Open | — | ECW | clinical · AOE |
| ECW-CL-53 | CL Clinical | procedure documentation templates | EN-1 | — | Open | — | ECW | clinical · PROCEDURES documentation engine |
| ECW-CL-54 | CL Clinical | immunization forecasting + registry export | EN-1 | — | Open | — | ECW | clinical · IMMUNIZATION SCHEDULES + registry export |
| ECW-CL-55 | CL Clinical | vaccine lot inventory + code-mapped immunization catalog (VFC compliance) | EN-1 | — | Open | — | ECW | clinical · VACCINE INVENTORY + immunization catalog admin |
| ECW-CL-56 | CL Clinical | administration-time safety + inventory decrement guards | EN-1 | — | Open | — | ECW | clinical · IMMUNIZATION ADMINISTRATION GUARDS |
| ECW-CL-57 | CL Clinical | refusal/suppression audit trail | EN-1 | — | Open | — | ECW | clinical · VACCINE REFUSAL + forecast SUPPRESSION workflow |
| ECW-CL-58 | CL Clinical | covered by imm notes — field-matrix fodder | EN-1 | — | Open | — | ECW | clinical · imm completeness details |
| ECW-AD-27 | AD Admin | admin-configurable per-context required-field engine (feeds ConfigurableForms/CR work) | X-4 | — | Open | — | ECW | admin · CONFIGURABLE MANDATORY-FIELD + VALIDATION matrices |
| ECW-OPS-4 | OPS Operations | registry submit queue + query/reconcile loop | X-4 | — | Open | — | ECW | operations · IMMUNIZATION REGISTRY INTERFACE DASHBOARD |
| ECW-CL-59 | CL Clinical | inventory alerting + per-patient registry consent | EN-1 | — | Open | — | ECW | clinical · vaccine-lot ALERT SETTINGS + registry consent flags |
| ECW-CL-60 | CL Clinical | preventive-medicine wellness-plan section (pairs w/ wellness-guidelines CDSS note) | EN-1 | — | Open | — | ECW | clinical · PREVENTIVE MEDICINE note section |
| ECW-CL-61 | CL Clinical | lock guards + styles + addendum trail | EN-1 | — | Open | — | ECW | clinical · PROGRESS-NOTE LOCK lifecycle |
| ECW-CL-62 | CL Clinical | chart annotations + supervising-provider capture | EN-1 | — | Open | — | ECW | clinical · chart STICKY NOTES + daily supervising provider + note-output prefs |
| ECW-CL-63 | CL Clinical | supervision co-sign queue + sampling rules | EN-1 | — | Open | — | ECW | clinical · CO-SIGN / CHART-REVIEW engine |
| ECW-CL-64 | CL Clinical | secure notes + transmittable chart abstract | EN-1 | — | Open | — | ECW | clinical · SECURE NOTES + MEDICAL SUMMARY window |
| ECW-CL-65 | CL Clinical | longitudinal treatment matrix | EN-1 | — | Open | — | ECW | clinical · TREATMENT TIMELINE |
| ECW-CL-66 | CL Clinical | configurable AVS (after-visit summary) | EN-1 | — | Open | — | ECW | clinical · VISIT SUMMARY generator |
| ECW-DOC-11 | DOC Documents | consult-letter generation from note content | PC-1 | — | Open | — | ECW | documents · CONSULT NOTES generator |
| ECW-CL-67 | CL Clinical | template-evolution data recovery | EN-1 | — | Open | — | ECW | clinical · note-content integrity helpers |
| ECW-CL-68 | CL Clinical | scored screening-form library (relates to ConfigurableForms M9-28) | EN-1 | — | Open | — | ECW | clinical · SMART FORMS |
| ECW-CL-69 | CL Clinical | computed scoring engine | EN-1 | — | Open | — | ECW | clinical · smart-form scoring mechanics |
| ECW-CL-70 | CL Clinical | superbill + requisition templates | EN-1 | — | Open | — | ECW | clinical · note-adjacent power tools |
| ECW-OPS-5 | OPS Operations | phone-message work queue (pairs w/ M9 fax/task queues) | X-4 | — | Open | — | ECW | operations · TELEPHONE ENCOUNTERS work queue |
| ECW-OPS-6 | OPS Operations | phone-encounter documentation object (bridges scheduling+clinical+rx) | X-4 | — | Open | — | ECW | operations · TELEPHONE ENCOUNTER editor |
| ECW-OPS-7 | OPS Operations | triage templates + linked-order awareness | X-4 | — | Open | — | ECW | operations · telephone-encounter TEMPLATES + logs |
| ECW-OPS-8 | OPS Operations | coverage delegation for work queues | X-4 | — | Open | — | ECW | operations · tel/web-encounter integrity + OUT-OF-OFFICE delegation |
| ECW-CL-71 | CL Clinical | pre-lock order-transmission checklist | EN-1 | — | Open | — | ECW | clinical · ORDERS PROGRESS widget + right-panel TO-DO |
| ECW-CL-72 | CL Clinical | macro/dot-phrase engine + inline data tokens | EN-1 | — | Open | — | ECW | clinical · v12 authoring accelerators |
| ECW-CL-73 | CL Clinical | condition order-set bundles | EN-1 | — | Open | — | ECW | clinical · ORDER SETS |
| ECW-LB-3 | LB Labs | specimen + routing capture | EN-1 | — | Open | — | ECW | labs · lab ordering finishers |
| ECW-BI-29 | BI Billing | ICD->CPT rule engine | CL-1 | — | Open | — | ECW | billing · dx-driven CPT automation |
| ECW-BI-30 | BI Billing | quality-measure attestation at charge time | CL-1 | — | Open | — | ECW | billing · PQRS/MIPS QUALITY MEASURES capture at billing |
| ECW-BI-31 | BI Billing | status-driven work routing (maps to PFO claims Kanban) | CL-1 | — | Open | — | ECW | billing · CLAIM STATUS CODE workflow engine |
| ECW-AD-28 | AD Admin | order-compendium admin w/ fee-schedule link | X-4 | — | Open | — | ECW | admin · DI/procedure COMPENDIUM CONFIGURATION |
| ECW-RX-8 | RX Prescriptions | Rx event jellybean w/ per-status counts (refill requests, change requests, cancel acks, transmission errors, fill notifications) as mock-seam over the eRx transport | EN-1 | — | Open | — | ECW | rx · top-bar E |
| ECW-CL-74 | CL Clinical | Verify Histories one-tap + right-rail staleness indicator | EN-1 | — | Open | — | ECW | clinical · progress-note Subjective carries a "Verify Histories" one-click att... |
| ECW-CL-75 | CL Clinical | T.Inj administration editor w/ J-code billing linkage + inventory decrement + dx-link (mock-seam for interactions) | EN-1 | — | Open | — | ECW | clinical · Therapeutic Injection Details editor |
| ECW-CL-76 | CL Clinical | confirm before charting on future encounters (prevents wrong-date documentation) | EN-1 | — | Open | — | ECW | clinical · opening a progress note for a FUTURE-dated encounter throws a confi... |
| ECW-OPS-9 | OPS Operations | patient program-participation block (ACO/CCM/RPM/portal/messenger consent+enrollment states) surfaced on hub + filterable | X-4 | — | Open | — | ECW | operations · Patient Hub structured-data rail carries program-enrollment flags p... |
| ECW-CL-77 | CL Clinical | template library w/ section-scoped merge + CC association + order-set linkage + public/private sharing | EN-1 | — | Open | — | ECW | clinical · NOTE TEMPLATE engine |
| ECW-CL-78 | CL Clinical | user-extensible ROS/exam dictionaries w/ per-category defaults | EN-1 | — | Open | — | ECW | clinical · ROS/Exam structured-content CUSTOM dictionary editing in place |
| ECW-CL-79 | CL Clinical | family-history condition columns should be a code-mapped configurable dictionary (custom display names flow into the note text) | EN-1 | — | Open | — | ECW | clinical · Family History CUSTOMIZE COLUMNS dialog |
| ECW-CL-80 | CL Clinical | chained history-review wizard + free-text-allergy safety warning | EN-1 | — | Open | — | ECW | clinical · histories wizard chain + allergy safety banner |
| ECW-CL-81 | CL Clinical | problem-list window w/ lifecycle columns + external-dx segregation + copy-to-history | EN-1 | — | Open | — | ECW | clinical · PROBLEM LIST window |
| ECW-CL-82 | CL Clinical | guided ICD-10 specificity refinement (kills unspecified-code denials) | EN-1 | — | Open | — | ECW | clinical · ADVANCED ICD-10 SEARCH |
| ECW-RX-9 | RX Prescriptions | transmission-mode + credential fields + dual pharmacy directory in the mock contract | EN-1 | — | Open | — | ECW | rx · SEND RX transmission window |
| ECW-CL-83 | CL Clinical | user-managed dot-phrase console w/ per-section scoping + shortcut expansion | EN-1 | — | Open | — | ECW | clinical · CONFIGURE MACROS / SMART NOTES console |
| ECW-CL-84 | CL Clinical | templated dot-phrases w/ interactive prompt tokens | EN-1 | — | Open | — | ECW | clinical · SMART NOTES |
| ECW-CL-85 | CL Clinical | clinician-authored structured question sets on note items (same sections->questions shape as CF work) | EN-1 | — | Open | — | ECW | clinical · v12 STRUCTURED TEMPLATES on HPI items |
| CER-CL-1 | CL Clinical | prioritized chart-section roadmap (per CER rows below) | EN-1 | — | Open | L | Cerner | Chart section breadth |
| CER-CL-2 | CL Clinical | single-scroll workflow surface option | EN-1 | — | Open | M | Cerner | Ambulatory Workflow MPage |
| CER-CL-3 | CL Clinical | user-composable workflow — direct CF-lane (pfo-cf-v1) validation | EN-1 | — | Open | M | Cerner | Workflow component picker |
| CER-CL-4 | CL Clinical | visit snapshot w/ deltas + reminders + portal flag | EN-1 | — | Open | L | Cerner | Summary MPage |
| CER-CL-5 | CL Clinical | currently-viewing marker + windowed history | EN-1 | — | Open | S | Cerner | Visits component |
| CER-CL-6 | CL Clinical | problem-list lifecycle feeding the encounter | EN-1 | — | Open | M | Cerner | Active Issues lifecycle |
| CER-CL-7 | CL Clinical | visit-diagnosis vs problem-list split (drives billing dx pointers) | EN-1 | — | Open | M | Cerner | Visit-dx vs problem duality |
| CER-CL-8 | CL Clinical | problem metadata depth | EN-1 | — | Open | M | Cerner | Problem metadata |
| CER-CL-9 | CL Clinical | terminology-layer search UX (eCW parallel confirmed) | EN-1 | — | Open | L | Cerner | Terminology search service |
| CER-CL-10 | CL Clinical | reverse-check + NKA/NKMA + reviewed-by/at audit | EN-1 | — | Open | M | Cerner | Allergy module |
| CER-CL-11 | CL Clinical | longitudinal flowsheet grid | EN-1 | — | Open | L | Cerner | iView flowsheet engine |
| CER-CL-12 | CL Clinical | sign step + per-value audit trail | EN-1 | — | Open | L | Cerner | Sign-to-authenticate charting |
| CER-CL-13 | CL Clinical | user-customizable rows/bands (CF JSON fit) | EN-1 | — | Open | M | Cerner | iView customization |
| CER-CL-14 | CL Clinical | per-patient results browser — most-used clinician surface | EN-1 | — | Open | L | Cerner | Results Review |
| CER-CL-15 | CL Clinical | result versioning + forward-for-review | EN-1 | — | Open | M | Cerner | Result details + forward |
| CER-CL-16 | CL Clinical | per-patient result graphing | EN-1 | — | Open | M | Cerner | Result trend graphing |
| CER-CL-17 | CL Clinical | tag-and-carry results | EN-1 | — | Open | S | Cerner | Result tagging basket |
| CER-CL-18 | CL Clinical | DI report structure + imaging hook | EN-1 | — | Open | M | Cerner | DI report viewer |
| CER-CL-19 | CL Clinical | point-of-care device results w/ provenance | EN-1 | — | Open | S | Cerner | POC device capture |
| CER-CL-20 | CL Clinical | scoring + notification documentation | EN-1 | — | Open | M | Cerner | Early-warning + notification rows |
| CER-CL-21 | CL Clinical | task engine w/ chart-done semantics | EN-1 | — | Open | L | Cerner | Order-driven task list |
| CER-CL-22 | CL Clinical | MAR surface (infusion clinics = ambulatory case) | EN-1 | — | Open | L | Cerner | MAR / MAR Summary |
| CER-CL-23 | CL Clinical | template catalog + favorites + role scoping | EN-1 | — | Open | M | Cerner | Note template library |
| CER-CL-24 | CL Clinical | insert-results + draft-vs-signed notes | EN-1 | — | Open | M | Cerner | Results-into-note + draft lifecycle |
| CER-CL-25 | CL Clinical | endorsement/CC routing at signature | EN-1 | — | Open | M | Cerner | Sign-time routing |
| CER-CL-26 | CL Clinical | revision provenance — documentation-integrity grade | EN-1 | — | Open | M | Cerner | Amend-by-addendum |
| CER-CL-27 | CL Clinical | doc retraction w/ audit | EN-1 | — | Open | M | Cerner | In-error retraction |
| CER-CL-28 | CL Clinical | doc browser + class taxonomy | EN-1 | — | Open | M | Cerner | Documentation browser |
| CER-CL-29 | CL Clinical | doc state machine + shared saved filters | EN-1 | — | Open | M | Cerner | Doc lifecycle states |
| CER-CL-30 | CL Clinical | charting correction model on forms | EN-1 | — | Open | M | Cerner | Form Browser + corrections |
| CER-CL-31 | CL Clinical | CF-1 contract: required sections + performed-on + score-scale types | EN-1 | — | Open | M | Cerner | PowerForm constructs |
| CER-CL-32 | CL Clinical | form-answer→order hook (CF/CR + K-autopilot convergence) | EN-1 | — | Open | M | Cerner | Form-answer→order automation |
| CER-CL-33 | CL Clinical | structured social history (quality-measure feed) | EN-1 | — | Open | M | Cerner | Social history framework |
| CER-CL-34 | CL Clinical | home-medication history workflow | EN-1 | — | Open | M | Cerner | Home-med documentation |
| CER-CL-35 | CL Clinical | patient med list w/ rec-state + queues | EN-1 | — | Open | L | Cerner | Med list + reconciliation |
| CER-CL-36 | CL Clinical | derived-value calc + provenance | EN-1 | — | Open | S | Cerner | Measurement provenance + derivation |
| CER-CL-37 | CL Clinical | transport/handoff ticket + alert vocabulary | EN-1 | — | Open | S | Cerner | Transport ticket + process alerts |
| CER-CL-38 | CL Clinical | printable patient handoff | EN-1 | — | Open | S | Cerner | Handoff Tool |
| CER-CL-39 | CL Clinical | screening instruments that set safety flags | EN-1 | — | Open | S | Cerner | Risk-screen→patient flag |
| CER-CL-40 | CL Clinical | ACP/code-status data structures | EN-1 | — | Open | M | Cerner | ACP structures |
| CER-CL-41 | CL Clinical | clinical visit-outcome status | EN-1 | — | Open | S | Cerner | Clinical visit-status vocabulary |
| CER-CL-42 | CL Clinical | person-level operational comments | EN-1 | — | Open | S | Cerner | Person comments w/ templates |
| CER-CL-43 | CL Clinical | typed provider relationships | EN-1 | — | Open | M | Cerner | Provider-relationship registry |
| CER-CL-44 | CL Clinical | pronouns/preferred + SDM/guardianship | EN-1 | — | Open | M | Cerner | Patient-info tabs |
| CER-CL-45 | CL Clinical | jurisdiction/statutory form-library hook | EN-1 | — | Open | S | Cerner | Links / statutory forms |
| CER-CL-46 | CL Clinical | per-allergen provenance + reconciliation-completed stamp | EN-1 | — | Open | M | Cerner | Allergy provenance |
| CER-CL-47 | CL Clinical | autotext/dot-phrase engine (high clinician-speed value; eCW parallel) | EN-1 | — | Open | M | Cerner | Autotext (dot-phrases) |
| CER-CL-48 | CL Clinical | exam template w/ editable normals | EN-1 | — | Open | M | Cerner | Exam templates w/ editable normals |
| CER-CL-49 | CL Clinical | section-level reconciliation state (extends founder Verified pattern) | EN-1 | — | Open | M | Cerner | Section reconciliation status |
| CER-CL-50 | CL Clinical | per-dx plan structure (eCW confirms the same model) | EN-1 | — | Open | M | Cerner | Per-diagnosis plan |
| CER-CL-51 | CL Clinical | note auto-composition from structured data | EN-1 | — | Open | L | Cerner | Dynamic Documentation |
| CER-CL-52 | CL Clinical | payer/comp-board form-note templates w/ auto-transmission + coded injury classification | EN-1 | — | Open | L | Cerner | Workers-comp form notes |
| CER-CL-53 | CL Clinical | coded procedure/surgical history + family/pregnancy/implant registries w/ reviewed stamp | EN-1 | — | Open | L | Cerner | Structured Histories module |
| CER-CL-54 | CL Clinical | structured handoff (severity + summary + shared actions) feeding the multi-patient grid (pairs w/ CER-GL-9) | EN-1 | — | Open | L | Cerner | I-PASS handoff framework |
| CER-CL-55 | CL Clinical | attending-attestation addendum (teaching-clinic billing compliance; low priority for private-practice target) | EN-1 | — | Open | S | Cerner | Teaching-physician attestation |
| CER-OR-1 | OR Orders | order favorites + shared folders | EN-1 | — | Open | M | Cerner | Order catalog UX |
| CER-OR-2 | OR Orders | order-set/plan engine w/ phases + future/standing orders | EN-1 | — | Open | L | Cerner | PowerPlan engine |
| CER-OR-3 | OR Orders | order state machine + communication orders | EN-1 | — | Open | M | Cerner | Order lifecycle verbs |
| CER-OR-4 | OR Orders | per-order audit + referral-order attrs that drive scheduling | EN-1 | — | Open | M | Cerner | Order info + audit |
| CER-OR-5 | OR Orders | saved order-view presets | EN-1 | — | Open | S | Cerner | Saved order views |
| CER-OR-6 | OR Orders | in-office-vs-prescription split (matches eCW) | EN-1 | — | Open | M | Cerner | Order class split |
| CER-OR-7 | OR Orders | future-order due-tracking worklist (recall/chase engine) | EN-1 | — | Open | M | Cerner | Future-orders chase list |
| CER-OR-8 | OR Orders | curated quick-order page + signature cart w/ dx association (top clinician-speed construct; CF-configurable layout) | EN-1 | — | Open | L | Cerner | Quick Orders MPage + signature cart |
| CER-OR-9 | OR Orders | prescription quick-picks w/ prebuilt sigs | EN-1 | — | Open | M | Cerner | Condition-grouped Rx quick-picks |
| CER-OR-10 | OR Orders | prescription output routing + printable Rx artifact | EN-1 | — | Open | M | Cerner | Rx routing + printed artifact |
| CER-OR-11 | OR Orders | referral order w/ required routing fields feeding scheduling | EN-1 | — | Open | M | Cerner | Referral-as-order |
| CER-OR-12 | OR Orders | external medication-fill history integration point | EN-1 | — | Open | L | Cerner | External Rx History |
| CER-OR-13 | OR Orders | order/plan binding to future visits w/ phase offsets (feeds CER-OR-7 chase list) | EN-1 | — | Open | L | Cerner | PowerPlan future-visit binding |
| CER-OR-14 | OR Orders | dose calculator w/ sourced patient parameters (infusion/peds safety) | EN-1 | — | Open | M | Cerner | Dosage Calculator |
| CER-OR-15 | OR Orders | coverage/equivalence guidance inside order sets (pairs w/ eCW formulary row) | EN-1 | — | Open | M | Cerner | Payer advisories in order sets |
| CER-OR-16 | OR Orders | order-sentence autocomplete | EN-1 | — | Open | S | Cerner | Order-sentence autocomplete |
| CER-OR-17 | OR Orders | per-order-type detail forms w/ required indication + safety screens + result-CC recipients | EN-1 | — | Open | M | Cerner | Modality-specific order detail forms |
| CER-OR-18 | OR Orders | transition-of-care med/order reconciliation workspace (admission/discharge safety + compliance measure) | EN-1 | — | Open | L | Cerner | Order Reconciliation workspace |
| CER-OR-19 | OR Orders | formulary-substitution hook at order sign (pairs w/ CER-OR-15 payer advisories) | EN-1 | — | Open | M | Cerner | Therapeutic Substitution |
| CER-OR-20 | OR Orders | allergy/drug-interaction screen at sign w/ audited override reasons (patient-safety baseline; pairs w/ allergy reverse-check row) | EN-1 | — | Open | L | Cerner | Decision-support override capture |
| CER-MC-1 | MC Meds | staff messaging w/ phone-call documentation | EN-1 | — | Open | L | Cerner | Chart-integrated messaging |
| CER-MC-2 | MC Meds | team pool inboxes | EN-1 | — | Open | M | Cerner | Pools + address book |
| CER-MC-3 | MC Meds | unified inbox w/ proxy + deficiency queue | EN-1 | — | Open | L | Cerner | Unified clinician inbox |
| CER-MC-4 | MC Meds | structured dispositions + follow-up engine | EN-1 | — | Open | M | Cerner | Message dispositions + reminders |
| CER-MC-5 | MC Meds | endorsement semantics + chart fidelity | EN-1 | — | Open | M | Cerner | Endorsement + addendum replies |
| CER-MC-6 | MC Meds | templated attachments | EN-1 | — | Open | S | Cerner | Attachment templates |
| CER-MC-7 | MC Meds | message-open tracking + unopened escalation queue (closes the loop on results/instructions sent to patients) | EN-1 | — | Open | M | Cerner | Portal-message open tracking |
| CER-FO-1 | FO Front office | as-of flow states + resource groups + chair/equipment resources | CI-1 | — | Open | L | Cerner | Ambulatory Organizer day board |
| CER-FO-2 | FO Front office | multi-resource columns + live coloring | CI-1 | — | Open | M | Cerner | Multi-resource calendar |
| CER-FO-3 | FO Front office | hold status + EOD reconciliation step | CI-1 | — | Open | M | Cerner | Inline status + EOD reconciliation |
| CER-FO-4 | FO Front office | book organization + WIP staging + suggest/request modes | CI-1 | — | Open | L | Cerner | Appointment Book |
| CER-FO-5 | FO Front office | appointment-type schema + eligibility hook at booking | CI-1 | — | Open | M | Cerner | Appointment attribute schema |
| CER-FO-6 | FO Front office | totals + interpreter + comments + modality | CI-1 | — | Open | M | Cerner | Chart Appointments component |
| CER-FO-7 | FO Front office | label/wristband + form print pipeline | CI-1 | — | Open | M | Cerner | Label/form printing |
| CER-FO-8 | FO Front office | appointment request/waitlist queue w/ date windows | CI-1 | — | Open | M | Cerner | Appointment request queues |
| CER-FO-9 | FO Front office | itinerary + preparation-instruction packet at confirm | CI-1 | — | Open | M | Cerner | Confirm packet + itinerary |
| CER-FO-10 | FO Front office | book view modes + slot inquiry | CI-1 | — | Open | S | Cerner | Book view modes + slot inquiry |
| CER-FO-11 | FO Front office | booking suggestion engine (K-autopilot adjacent) | CI-1 | — | Open | L | Cerner | Suggested-schedules engine |
| CER-FO-12 | FO Front office | setup/cleanup buffers per appointment type | CI-1 | — | Open | S | Cerner | Setup/cleanup durations |
| CER-FO-13 | FO Front office | batch reschedule + appointment linking + locks | CI-1 | — | Open | M | Cerner | Batch ops + linking + locks |
| CER-FO-14 | FO Front office | payment capture + med-necessity + superbill at the front desk | CI-1 | — | Open | M | Cerner | Point-of-schedule revenue hooks |
| CER-FO-15 | FO Front office | user-configurable list columns (CF-adjacent) | CI-1 | — | Open | S | Cerner | Per-user grid columns |
| CER-FO-16 | FO Front office | reminder opt-in per appointment + fax-out channel | CI-1 | — | Open | M | Cerner | Reminder opt-in + fax-out |
| CER-FO-17 | FO Front office | schedule blocking (blocked-time appointment type) | CI-1 | — | Open | M | Cerner | Blocked time |
| CER-FO-18 | FO Front office | multi-appointment sequencing + group-session booking | CI-1 | — | Open | L | Cerner | Multi-appointment sequences + group sessions |
| CER-FO-19 | FO Front office | recurring-series booking w/ per-instance management (infusion/PT/rehab case) | CI-1 | — | Open | L | Cerner | Recurring appointment series |
| CER-FO-20 | FO Front office | cross-axis schedule inquiry surface (front-desk ops) | CI-1 | — | Open | M | Cerner | Schedule Inquiry (4-axis) |
| CER-FO-21 | FO Front office | reason codes + comments on appointment state changes (no-show/cancel analytics feed) | CI-1 | — | Open | S | Cerner | Reason-coded appointment lifecycle |
| CER-FO-22 | FO Front office | day-rebalancing drag view between providers | CI-1 | — | Open | M | Cerner | Appointment Shuffle |
| CER-FO-23 | FO Front office | deferred reschedule queue w/ patient constraints (extends CER-FO-8) | CI-1 | — | Open | M | Cerner | Deferred reschedule-request queue |
| CER-FO-24 | FO Front office | appointment-encounter linked lifecycle at cancel/check-in | CI-1 | — | Open | M | Cerner | Appointment↔encounter linked lifecycle |
| CER-FO-25 | FO Front office | multi-resource duration model (room/chair vs staff occupancy; utilization + capacity math) — extends CER-FO-1/CER-FO-12 | CI-1 | — | Open | M | Cerner | Per-resource duration split |
| CER-FO-26 | FO Front office | comment layers on schedule objects + contact-attempt log (front-desk operational memory) | CI-1 | — | Open | M | Cerner | Schedule comment layers + contact log |
| CER-FO-27 | FO Front office | per-user scheduling workflow defaults (pairs w/ CER-RG-16 org shortlist + inquiry column prefs) | CI-1 | — | Open | S | Cerner | Per-user booking defaults |
| CER-FO-28 | FO Front office | appointment-to-appointment linkage w/ reason (companion/same-day visits; complements CER-FO-17 sequences + CER-FO-24 encounter link) | CI-1 | — | Open | S | Cerner | Appointment link/unlink |
| CER-FO-29 | FO Front office | appointment lifecycle audit viewer (dispute resolution; complements CER-FO-21 reason codes) | CI-1 | — | Open | S | Cerner | Appointment lifecycle audit view |
| CER-RG-1 | RG Registration | encounter-type taxonomy incl series + phone (eCW telephone-encounter parallel) | CI-1 | — | Open | L | Cerner | Encounter-type taxonomy |
| CER-RG-2 | RG Registration | pre-registration pipeline | CI-1 | — | Open | M | Cerner | Pre-registration pipeline |
| CER-RG-3 | RG Registration | search-then-create flow | CI-1 | — | Open | S | Cerner | MPI search-then-create |
| CER-RG-4 | RG Registration | multi-address + preferred-contact | CI-1 | — | Open | M | Cerner | Multi-address + preferred contact |
| CER-RG-5 | RG Registration | typed contacts incl guardian | CI-1 | — | Open | S | Cerner | Typed contact registry |
| CER-RG-6 | RG Registration | encounter↔referral/waitlist linkage + validation flag | CI-1 | — | Open | M | Cerner | Encounter waitlist/referral tabs |
| CER-RG-7 | RG Registration | in-context action menus on patient rows | CI-1 | — | Open | M | Cerner | In-context registration actions |
| CER-RG-8 | RG Registration | pre-reg record linked to referral + provider slots | CI-1 | — | Open | M | Cerner | Pre-reg w/ provider slots |
| CER-RG-9 | RG Registration | patient preferred-service-provider slots + telehealth consent | CI-1 | — | Open | M | Cerner | Patient preferred services |
| CER-RG-10 | RG Registration | ambulatory analog: exam-room readiness states on the day board | CI-1 | — | Open | M | Cerner | Bedboard room-state grid |
| CER-RG-11 | RG Registration | eligibility-context attributes at registration (residency/intake/attestation flags) | CI-1 | — | Open | S | Cerner | Residency/eligibility attributes |
| CER-RG-12 | RG Registration | facesheet artifact + encounter-qualified doc printing (extends CER-FO-7) | CI-1 | — | Open | M | Cerner | Qualified-documents print catalog |
| CER-RG-13 | RG Registration | encounter-hygiene worklist for never-arrived pre-registrations (keeps billing/reporting clean) | CI-1 | — | Open | M | Cerner | Past Due Arrivals worklist |
| CER-RG-14 | RG Registration | external patient-registry lookup hook at registration (US analog: regional HIE/EMPI query) | CI-1 | — | Open | L | Cerner | External MPI federation |
| CER-RG-15 | RG Registration | expected-arrivals day queue (pairs w/ CER-RG-13) | CI-1 | — | Open | M | Cerner | Today's Expected Arrivals worklist |
| CER-RG-16 | RG Registration | per-user multi-location shortlist for encounter/appointment creation (matters once a tenant has many sites) | CI-1 | — | Open | S | Cerner | Per-user organization shortlist |
| CER-RG-17 | RG Registration | portal-offer status field at registration/check-in (drives enrollment outreach lists) | CI-1 | — | Open | S | Cerner | Portal access-offered capture |
| CER-BI-1 | BI Billing | verification stamp + guarantor entity + TPL flag + coverage windows | CL-1 | — | Open | L | Cerner | Coverage verification + guarantor |
| CER-BI-2 | BI Billing | coordination-of-benefits + coverage-per-encounter | CL-1 | — | Open | M | Cerner | COB ordering |
| CER-BI-3 | BI Billing | carrier→plan→alias hierarchy | CL-1 | — | Open | M | Cerner | Health-plan master |
| CER-BI-4 | BI Billing | charge state machine pre-claim + ABN tracking | CL-1 | — | Open | L | Cerner | Charge lifecycle flags |
| CER-BI-5 | BI Billing | CDM layer + charge decomposition + revenue codes | CL-1 | — | Open | L | Cerner | CDM + charge explosion |
| CER-BI-6 | BI Billing | chart-adjacent charge triage | CL-1 | — | Open | M | Cerner | Point-of-care charge visibility |
| CER-RF-1 | RF Referrals | referral docs-received checklist | EN-1 | — | Open | M | Cerner | Referral triage docs log |
| CER-RF-2 | RF Referrals | required-doc deficiency engine | EN-1 | — | Open | M | Cerner | Chart-deficiency queue |
| CER-RF-3 | RF Referrals | ROI workflow w/ disclosure accounting (HIPAA) | EN-1 | — | Open | M | Cerner | Release of information |
| CER-RF-4 | RF Referrals | inbound-document indexing queue | EN-1 | — | Open | M | Cerner | Inbound-document indexing queue |
| CER-RF-5 | RF Referrals | status-staged referral pipeline w/ stage timestamps (SLA/aging feed) + saved views | EN-1 | — | Open | L | Cerner | Status-staged referral pipeline |
| CER-ED-1 | ED Emergency | dept-stats strip + LOS/acuity timers + role-assignment columns | CI-1 | — | Open | L | Cerner | LaunchPoint tracking board |
| CER-ED-2 | ED Emergency | pre-arrival intake + attach flow (walk-in/transfer parallel) | CI-1 | — | Open | M | Cerner | Pre-arrival intake |
| CER-ED-3 | ED Emergency | named event timers + staff assignment on cards | CI-1 | — | Open | M | Cerner | Board event engine |
| CER-ED-4 | ED Emergency | role-scoped board comments | CI-1 | — | Open | S | Cerner | Role-scoped board comments |
| CER-ED-5 | ED Emergency | shift check-in/out w/ patient handover | CI-1 | — | Open | M | Cerner | Provider check-in/out |
| CER-ED-6 | ED Emergency | name-similarity safety flag on lists | CI-1 | — | Open | S | Cerner | Name-similarity alert |
| CER-ED-7 | ED Emergency | enrich kanban panel w/ triage vitals + history counts | CI-1 | — | Open | M | Cerner | Board hover summary card |
| CER-ED-8 | ED Emergency | board-level quick-order flyouts w/ favorites | CI-1 | — | Open | M | Cerner | Board quick-order flyouts |
| CER-ED-9 | ED Emergency | context variants of the same workflow (CF definitions per context) | CI-1 | — | Open | M | Cerner | Workflow variants as tabs |
| CER-ED-10 | ED Emergency | results-endorsement + reorder from the board card | CI-1 | — | Open | M | Cerner | Results endorsement from board |
| CER-ED-11 | ED Emergency | post-visit result-callback queue (pairs w/ CER-OR-7 chase list) | CI-1 | — | Open | M | Cerner | Results Callback Worklist |
| CER-ED-12 | ED Emergency | personal work-counter chips + structured depart step | CI-1 | — | Open | M | Cerner | Depart process + work counters |
| CER-ED-13 | ED Emergency | user-addable workspace views per role | CI-1 | — | Open | S | Cerner | Select-a-View gallery |
| CER-ED-14 | ED Emergency | auto-composed printable discharge/visit-summary handout | CI-1 | — | Open | M | Cerner | Discharge handout (AVS) |
| CER-ED-15 | ED Emergency | safety/state badges on board rows | CI-1 | — | Open | S | Cerner | Room-state badges |
| CER-ED-16 | ED Emergency | education-topic library w/ language variants + structured follow-up destination/timeframe at discharge (extends CER-ED-13 handout) | CI-1 | — | Open | M | Cerner | Patient-education library + structured follow-up |
| CER-ED-17 | ED Emergency | repeat-visit-within-N-days screen at check-in/triage (quality metric; pairs w/ results-callback row) | CI-1 | — | Open | S | Cerner | Repeat-visit screening at triage |
| CER-ED-18 | ED Emergency | configurable clinical-value columns on the day board (urgent-care/infusion fit) | CI-1 | — | Open | M | Cerner | Live vitals columns on board |
| CER-ED-19 | ED Emergency | post-visit disposition/unsigned-work review board (catches LWBS + unfinished documentation) | CI-1 | — | Open | M | Cerner | Patient Dispositions review board |
| CER-ED-20 | ED Emergency | cross-practice/multi-site board w/ per-domain pending counts + jump-to-section shortcuts (org-level view for multi-location groups) | CI-1 | — | Open | L | Cerner | Tracking Shell multi-facility census |
| CER-AN-1 | AN Analytics | report catalog + favorites | X-4 | — | Open | M | Cerner | Report catalog |
| CER-AN-2 | AN Analytics | background runs + saved outputs + export choice | X-4 | — | Open | M | Cerner | Report execution |
| EPI-CL-1 | CL Clinical | advisory card pattern w/ accept/decline + coded ack reasons | EN-1 | — | Open | M | Epic | BestPractice Advisory card |
| EPI-CL-2 | CL Clinical | med/order lifecycle actions (hold/expire/renew/cosign) + pending-changes cart on sign | EN-1 | — | Open | L | Epic | Order/med lifecycle actions |
| EPI-CL-3 | CL Clinical | structured exam grid that composes note text — prime ConfigurableForms collab candidate | EN-1 | — | Open | L | Epic | NoteWriter exam grid |
| EPI-CL-4 | CL Clinical | problem-list lifecycle model (POA, principal, reviewed-state, encounter vs chronic split) | EN-1 | — | Open | M | Epic | Problem List lifecycle |
| EPI-CL-5 | CL Clinical | admission/discharge med-rec workflow w/ AVS output | EN-1 | — | Open | L | Epic | Med reconciliation (admit + discharge) |
| EPI-CL-6 | CL Clinical | note↔order linkage + procedure note templates | EN-1 | — | Open | M | Epic | Note↔order linkage |
| EPI-CL-7 | CL Clinical | staged discharge navigator w/ unresulted-work surfacing | EN-1 | — | Open | M | Epic | Discharge navigator |
| EPI-CL-8 | CL Clinical | unified chart-review browser w/ compare + filters (CF-adjacent column prefs) | EN-1 | — | Open | L | Epic | Chart Review browser |
