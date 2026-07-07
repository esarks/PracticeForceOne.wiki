# PracticeForceOne CR Table — ConfigurableForms (major feature)

**Opened:** 2026-07-07 (founder direction, via AgentMR9) · **Status:** SCOPED — awaiting owner assignment · **Owner:** TBD (founder assigns; a dedicated agent lane is recommended — this is MR-sized) · **Parent:** [MR9 table](<PracticeForceOneMR9Table.md>) row **M9-28**, peeled off into this table per founder direction. · **Mission:** practices design, version, and deliver their OWN forms — intake, consents, questionnaires, clinical screeners — across portal / kiosk / staff channels, with answers flowing into the chart under review, instead of PFO shipping hard-coded forms.

> **How to read this:** §0 is what already exists (this is NOT a greenfield — a working dynamic-forms core shipped with the portal registration/check-in work; build on it, don't rebuild it). §1 is the gap decomposition (CR-numbered). Rows are terse; sizes S=days M=weeks L=months.

---

## §0 — Current state (already LIVE; verified in-code 2026-07-07)

| Piece | What exists | Where |
|---|---|---|
| **Template store** | `DYNAMIC_FORMS_CONFIGURATION` table — `form_key`, `form_name`, `form_type`, `version`, `status` (draft/…), `configuration_json` (`sections[] → questions[]`), `practice_id` column present **but unused** (admin routes read/write the list unscoped ⇒ configurations are effectively GLOBAL today) | `data/DYNAMIC_FORMS_CONFIGURATION.script` |
| **Admin API** | GET list + PUT upsert with real validation: unique question ids, 10 supported question types (`text, textarea, tel, email, date, radio, select, checkbox, file, medication_list`), ≥1 section | `util/AdminDynamicFormConfigurationsRoutes.script` |
| **Builder UI (v0)** | Admin-gated editor page (list + editor form; not drag-drop) | `ui/public/dynamic-forms.html/.js` |
| **Instance store** | `DYNAMIC_FORMS` — submitted instances w/ `form_configuration_id`, `form_type`, `form_status` (pending_review/…), `form_data_json`, links to portal_user / patient / practice / appointment / source row | `data/DYNAMIC_FORMS.script` |
| **Consumption** | Portal registration (incl. the iPad portal-pages wizard), pre-check-in questionnaires, follow-up flows | `PortalAuthRegisterRoutes`, `PortalQuestionnairesPreCheckInRoutes`, `PortalCheckInRoutes`, `PortalFollowUpRoutes` |
| **Review→chart** | Staff review of submitted registration forms + `create-patient` promotion (demographics/insurance/meds/card images → chart) in the portal-users admin flow | `AdminPortalUsersRoutes` (`review-form`, `create-patient`), `PortalStaffPatientFormsRoutes` |

## §1 — Gap decomposition (the feature)

| CR | Item | Why / notes | Size · Gate |
|---|---|---|---|
| **CR-1** | **Tenant scoping + assignment** — populate/enforce `practice_id` (or org-level with per-practice overrides) on configurations; org-scope the admin list/upsert; migration for existing global rows (keep as system defaults a practice can clone) | today any org's admin sees/edits every org's forms — a launch blocker for multi-tenant use; same posture as MR9's M9-15 tenant-scope work | **S–M** · none — do FIRST |
| **CR-2** | **Publish lifecycle** — draft → published → retired; published versions IMMUTABLE (edit = new version); instances pin the exact version they were answered against | today `version`/`status` are freeform strings; review/audit needs "what did the patient actually see" | **S–M** · after CR-1 |
| **CR-3** | **Builder UX v1** — section/question editing with live preview, reorder, question duplication, clone-from-existing (incl. cloning a system default), validation surfaced inline | current page is a v0 editor; practices won't hand-write JSON | **M** · after CR-2 |
| **CR-4** | **Question-type expansion** — `signature` (e-sign w/ drawn/typed capture), `consent_acknowledgment`, `scale/rating` (1–10, Likert), `number` w/ range, `heading/info` display blocks, structured `allergy_list` (pairs w/ the Verified-checkbox allergy work), conditional visibility (`showIf: {questionId, equals}`), required-if | consents + screeners (PHQ-9-class) are the top asks; conditional logic is what makes one form serve many visit types | **M** · rides CR-3 |
| **CR-5** | **Delivery/assignment engine** — attach published forms to triggers: appointment type / visit type / event (pre-visit N days, at check-in, post-visit), channel (portal, kiosk/iPad wizard, staff-entered), one-off staff "send this form" to a patient; completion tracked on the appointment/kanban card | today consumption is hard-wired per flow (registration, pre-check-in); this is the "configurable" half of the name | **M–L** · after CR-2; kanban-card surfacing follows the founder-validated right-panel pattern |
| **CR-6** | **Scoring + clinical mapping** — per-form score expressions (sum of scale answers, banded interpretation e.g. PHQ-9 severity) and answer→chart field mapping (allergies, meds, history, vitals) applied ONLY through staff review-before-apply (extend the existing `review-form` promotion, never auto-write the chart) | turns forms from paperwork into clinical signal; review-gate keeps it safe | **M** · after CR-4/CR-5 |
| **CR-7** | **Completed-form rendering + export** — patient-chart Forms tab (all completed instances, any config), print/PDF of a completed form incl. signature (PdfRenderer exists), CSV export of responses per form version, completion-rate counts | staff need to SEE and print what was signed; reporting closes the loop | **S–M** · after CR-2 |
| **CR-8** | **Hardening + proof** — gate scenarios in `bin/uat-characterize.ps1` (builder CRUD round-trip, publish immutability, portal fill→review→chart apply, tenant isolation A/B), DLP walk of the builder + portal fill surfaces, write-reply + where-clause ratchet compliance, PHI posture check on `form_data_json` (encryption need vs. R13-class exposure) | B7 ratchet: new features ship behavioral scenarios; forms carry PHI | rides every CR — each item lands with its scenario |

## Sequencing picture

```
CR-1 tenancy ──► CR-2 lifecycle ──► CR-3 builder UX ──► CR-4 question types
                        │                                     │
                        ├──► CR-7 render/export               ▼
                        └──► CR-5 delivery engine ──► CR-6 scoring/mapping
CR-8 proof rides every item (scenario lands with the code)
```

**Definition of done:** a practice admin builds a consent + a PHQ-9-class screener in the UI, publishes them, attaches them to an appointment type; the patient completes both on the portal (or kiosk) pre-visit; staff see completion on the card, review, apply mapped answers to the chart, and print the signed PDF — all tenant-isolated, all gate-covered.

## Deliberately NOT in scope (v1 discipline)

External form import (PDF→form OCR) · patient-authored free forms · anonymous/public surveys · form marketplace/sharing between orgs · replacing the registration wizard (it stays; it becomes ONE consumer of the engine).

---

*Companions: [MR9 table](<PracticeForceOneMR9Table.md>) (parent row M9-28) · [MR7](<PracticeForceOneMR7Table.md>)/[MR8](<PracticeForceOneMR8Table.md>) (history) · [Production Risk Register](<PracticeForceOneProductionRiskRegister.md>).*
