# PracticeForceOne — Legacy → Configurable-Forms (CF) Conversion Program

**Owner: AgentDLP** (founder decision 2026-07-12: convert every non-CF page to CF, systematically; DLP builds net-new CFs full-fidelity incl. the cf-runtime engine capabilities they need). CF engine file `cf-runtime.js` is shared with **AgentCF** — additive/announced edits only. Ownership split in AGENTS.md 2026-07-12.

Live build 1734 · updated 2026-07-12. Status: ⬜ not started · 🟡 in progress · ✅ live+verified.

## A. Net-new CF needed (no existing twin) — the real build work

| Page (`/ui/*.html`) | New formType | Pri | Status | Notes |
|---|---|---|---|---|
| portal-users | portal_users_cf | P1 | 🟡 building | FIRST conversion. List /api/admin/portal-users?q=&status=; actions POST /{id}/{verb}; registration review rides on patientForms[]. Engine adds: status-filter dropdown, nested read-only form render, parameterized request action. |
| payments | payments_cf | P1 | ⬜ | Checkout demo step; front-desk copay posting (money-guard live). CF-F-PAY. |
| pharmacies | pharmacies_cf | P1 | ⬜ | eRx demo step; pharmacy directory (EncounterCF eRx picks from it). |
| verify-insurance | verify_insurance_cf | P1 | ⬜ | Eligibility demo step; contact+coverage+eligibility check. Kanban already links here. |
| remittance | remittance_cf | P2 | ⬜ |  |
| appeals | appeals_cf | P2 | ⬜ |  |
| ar-followup | ar_followup_cf | P2 | ⬜ |  |
| secondary-billing | secondary_billing_cf | P2 | ⬜ |  |
| statements | statements_cf | P2 | ⬜ |  |
| clearinghouse | clearinghouse_cf | P2 | ⬜ |  |
| edi-queue | edi_queue_cf | P2 | ⬜ |  |
| eligibility-queue | eligibility_queue_cf | P2 | ⬜ |  |
| organizations | organizations_cf | P2 | ⬜ |  |
| practices | practices_cf | P2 | ⬜ |  |
| practice-locations | practice_locations_cf | P2 | ⬜ |  |
| provider-teams | provider_teams_cf | P2 | ⬜ |  |
| rbac-admin | rbac_admin_cf | P2 | ⬜ |  |
| users | users_cf | P2 | ⬜ |  |
| reports | reports_cf | P3 | ⬜ |  |
| audit | audit_cf | P3 | ⬜ |  |
| cpt-codes | cpt_codes_cf | P3 | ⬜ |  |
| icd-codes | icd_codes_cf | P3 | ⬜ |  |
| medication-codes | medication_codes_cf | P3 | ⬜ |  |
| reference-codes | reference_codes_cf | P3 | ⬜ |  |
| rules | rules_cf | P3 | ⬜ |  |
| documents | documents_cf | P3 | ⬜ |  |
| dynamic-forms | dynamic_forms_cf | P3 | ⬜ |  |
| check-patient-insurance | check_patient_insurance_cf | P3 | ⬜ |  |
| verify-insurance-match | verify_insurance_match_cf | P3 | ⬜ |  |

## B. Legacy TWIN pages (CF already built by AgentCF) — retire / re-point navigation (DLP wiring lane)

| Legacy page | Existing CF | Status | Notes |
|---|---|---|---|
| authorizations | authorizations_cf | ⬜ | Re-point sidebar/kanban links to the CF; retire or redirect the legacy page. |
| charge-master | charge_master_cf | ⬜ | Re-point sidebar/kanban links to the CF; retire or redirect the legacy page. |
| claim-review | claim_review_cf | ⬜ | Re-point sidebar/kanban links to the CF; retire or redirect the legacy page. |
| claims | claims_cf | ⬜ | Re-point sidebar/kanban links to the CF; retire or redirect the legacy page. |
| denials | denials_cf | ⬜ | Re-point sidebar/kanban links to the CF; retire or redirect the legacy page. |
| edi | edi_cf | ⬜ | Re-point sidebar/kanban links to the CF; retire or redirect the legacy page. |
| eligibility | eligibility_cf | ⬜ | Re-point sidebar/kanban links to the CF; retire or redirect the legacy page. |
| encounters | encounter_cf | ⬜ | Re-point sidebar/kanban links to the CF; retire or redirect the legacy page. |
| patient-chart | patient_chart_cf | ⬜ | Re-point sidebar/kanban links to the CF; retire or redirect the legacy page. |
| patients | patients_cf | ⬜ | Re-point sidebar/kanban links to the CF; retire or redirect the legacy page. |
| payers | payers_cf | ⬜ | Re-point sidebar/kanban links to the CF; retire or redirect the legacy page. |
| practice-ehr-availability-templates | availability_cf | ⬜ | Re-point sidebar/kanban links to the CF; retire or redirect the legacy page. |
| practice-ehr-calendar | appointments_cf (SchedulingCF) | ⬜ | Re-point sidebar/kanban links to the CF; retire or redirect the legacy page. |
| practice-ehr-charge-review | charge_master_cf | ⬜ | Re-point sidebar/kanban links to the CF; retire or redirect the legacy page. |
| practice-ehr-encounter | encounter_cf | ⬜ | Re-point sidebar/kanban links to the CF; retire or redirect the legacy page. |
| providers | providers_cf | ⬜ | Re-point sidebar/kanban links to the CF; retire or redirect the legacy page. |

## C. Evaluate — likely stay bespoke (not CRUD-form-shaped: AI, dev tools, settings, dashboards)

`ai-features`, `charge-optimization`, `medical-evidence`, `pa-metrics`, `practice-ai-settings`, `backups`, `runtime-log`, `script-builder`, `diagnostic`, `staging`, `settings`, `theme-settings`, `verify`

Excluded from the program (auth, dashboard cockpit, kanban board, EHR-home hub, CF wrappers): `login, register, forgot/reset-password, dashboard, kanban, practice-ehr, cf/encounter-cf/patient-chart-cf wrappers, worklist, button-tactile-demo`.

