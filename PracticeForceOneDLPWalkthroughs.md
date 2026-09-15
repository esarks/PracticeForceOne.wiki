# DLP Deep-Dive Walkthroughs — the index

> ### CURRENT DLP CORPUS — BUILD 2254 `ac440f629`
>
> **86 journeys · 82 PASS · 3 BLOCKED · 1 FAIL** · run 2026-08-15T18:43:12.280Z
>
> The serving build was verified **unmoved before, during and after** the run, so every page below
> describes ONE artifact rather than several.
>
> **Not-PASS verdicts:**
> `BLOCKED` **DLP7** — 1 of 19 step verbs are not implemented in this engine yet
> `FAIL` **DLP4J** — 1 step(s) failed
> `BLOCKED` **DLP8** — 1 of 16 step verbs are not implemented in this engine yet
> `BLOCKED` **PROD-OASIS-01** — 3 of 15 step verbs are not implemented in this engine yet
>
> **This is CURRENT CORPUS evidence, NOT a Gate-1 certification.** Practice isolation is still
> failing, portal P0-C remains open pending its dedicated classifier, and the release runway is
> not settled. A certification run re-stamps this page from that exact build.

*Generated from `docs/dlp/dlp-journeys.json` by `bin/build-walkthrough-index.mjs`. Every journey
the harness can run has a page here; a journey added to the definitions appears on the next run.*

Each walkthrough is written BY THE RUN — the numbers, verdicts and board states in it were
observed on the live system at the moment the journey executed, not composed by hand.

**How to read one:** the story in one sentence, then step by step what the platform did, what
the inference engine said and why, where the patient landed on the Kanban, and the verdict.


> **Every journey starts at the patient portal.** The patient registers from home, confirms
> their email, and the front desk accepting the registration is what CREATES the chart -
> nobody at the clinic types the patient in. Four journeys stop before that acceptance and
> deliberately have no chart at all: their card waits in Review Registration. See
> [PracticeForceOneDLPPortalFirstEntry](PracticeForceOneDLPPortalFirstEntry).
> **Naming note.** These are the DEEP-DIVE suite (`…DeepDiveWalkthrough.md`). Older pages named
> `PracticeForceOneDLP5Walkthrough.md` / `DLP6` / `DLP7` (July 2026) belong to a DIFFERENT,
> earlier journey series — same-looking names, different files, different scenarios.

## ReCenter Medical LLC

### Full clinical day

- `PASS` [DLP9](PracticeForceOneDLP9DeepDiveWalkthrough) — **DLP9**, lands in `visit_in_progress`. Eleanor Whitfield returns.
- `PASS` [DLP9A](PracticeForceOneDLP9ADeepDiveWalkthrough) — **DLP9A**, lands in `visit_in_progress`. Obadiah Stern returns.
- `PASS` [DLP9B](PracticeForceOneDLP9BDeepDiveWalkthrough) — **DLP9B**, lands in `visit_in_progress`. Arthur returns because the cough did not settle.
- `PASS` [DLP9C](PracticeForceOneDLP9CDeepDiveWalkthrough) — **DLP9C**, lands in `visit_in_progress`. A returning patient whose prior visit ended in coding.
- `PASS` [LANE-MED-VISIT-IN-PROGRESS](PracticeForceOneLANE-MED-VISIT-IN-PROGRESSDeepDiveWalkthrough) — **Anneliese Hartmann (LANE-MED)**, lands in `visit_in_progress`. The provider is with her right now.
- `PASS` [LANE-MED-DOCUMENTATION-INCOMPLETE](PracticeForceOneLANE-MED-DOCUMENTATION-INCOMPLETEDeepDiveWalkthrough) — **Ottilie Rasmussen (LANE-MED)**, lands in `documentation_incomplete`. Her chart genuinely owes documentation: an NSAID and metformin sitting on a stage 3b kidney patient.
- `PASS` [LANE-MED-READY-TO-SIGN](PracticeForceOneLANE-MED-READY-TO-SIGNDeepDiveWalkthrough) — **Ignatius Farrow (LANE-MED)**, lands in `ready_to_sign`. Documentation is satisfied.

### Registration → human review

- `PASS` [DLP1A](PracticeForceOneDLP1ADeepDiveWalkthrough) — **Howard Brenner (DLP1A)**, lands in `review_registration`. Howard Brenner, 71, has just moved to the area and needs a new primary care practice.
- `PASS` [DLP3](PracticeForceOneDLP3DeepDiveWalkthrough) — **Arthur Pemberton (DLP3)**, lands in `review_registration`. Arthur Pemberton has just registered from home and is waiting for the front desk to review the submission.
- `PASS` [DLP3A](PracticeForceOneDLP3ADeepDiveWalkthrough) — **Yolanda Reyes-Fitch (DLP3A)**, lands in `patient_needs_schedule`. Yolanda Reyes-Fitch was reviewed and accepted, and now needs an appointment.
- `PASS` [DLP3B](PracticeForceOneDLP3BDeepDiveWalkthrough) — **Desmond Achebe (DLP3B)**, lands in `patient_scheduled`. Desmond Achebe is booked for today and expected.
- `PASS` [DLP3C](PracticeForceOneDLP3CDeepDiveWalkthrough) — **Marguerite Solberg (DLP3C)**, lands in `needs_pre_check_in`. Marguerite Solberg is booked, but the practice requires a pre-check-in they have not completed.
- `PASS` [DLP3D](PracticeForceOneDLP3DDeepDiveWalkthrough) — **Terrence Blackwood (DLP3D)**, lands in `patient_arrived`. Terrence Blackwood has walked in and is waiting in reception.
- `PASS` [DLP3E](PracticeForceOneDLP3EDeepDiveWalkthrough) — **Ingrid Halvorsen (DLP3E)**, lands in `ready_for_intake`. Ingrid Halvorsen is checked in and ready to be taken to a room.
- `PASS` [DLP3F](PracticeForceOneDLP3FDeepDiveWalkthrough) — **Ramon Villanueva (DLP3F)**, lands in `ready_to_encounter`. Ramon Villanueva is in a room with intake underway.
- `PASS` [DLP3G](PracticeForceOneDLP3GDeepDiveWalkthrough) — **Cecily Marchetti (DLP3G)**, lands in `ready_for_provider`. Cecily Marchetti has finished intake and is waiting for the provider.
- `PASS` [DLP3H](PracticeForceOneDLP3HDeepDiveWalkthrough) — **Obadiah Stern (DLP3H)**, lands in `visit_in_progress`. Obadiah Stern is with the provider now.
- `PASS` [DLP3I](PracticeForceOneDLP3IDeepDiveWalkthrough) — **Rosalind Nakamura (DLP3I)**, lands in `documentation_incomplete`. Rosalind Nakamura is mid-visit with real clinical complexity — diabetes with kidney involvement, hypertension, metformin and lisinopril on board.
- `PASS` [DLP3J](PracticeForceOneDLP3JDeepDiveWalkthrough) — **Fitzgerald Okonkwo (DLP3J)**, lands in `ready_to_sign`. Fitzgerald Okonkwo has complete documentation — only the signature remains.
- `PASS` [DLP3K](PracticeForceOneDLP3KDeepDiveWalkthrough) — **Beatrice Lindqvist (DLP3K)**, lands in `ready_for_coding`. Beatrice Lindqvist is signed and handed to coding.
- `PASS` [DLP3L](PracticeForceOneDLP3LDeepDiveWalkthrough) — **Desmond Achterberg (DLP3L)**, lands in `insurance_exception`. Desmond Achterberg is booked, but his coverage came back with a problem.
- `PASS` [DLP3M](PracticeForceOneDLP3MDeepDiveWalkthrough) — **Rosalind Vantongeren (DLP3M)**, lands in `blocked_review`. Rosalind Vantongeren never arrived.
- `PASS` [DLP3N](PracticeForceOneDLP3NDeepDiveWalkthrough) — **Cormac Delacroix-Bell (DLP3N)**, lands in `ready_to_claim`. Cormac Delacroix-Bell has been seen, documented, signed, and the coding has been approved.
- `PASS` [DLP3O](PracticeForceOneDLP3ODeepDiveWalkthrough) — **Imelda Strathmore (DLP3O)**, lands in `claim_needs_scrub`. Imelda Strathmore has a claim that exists but has not been scrubbed.
- `PASS` [DLP3P](PracticeForceOneDLP3PDeepDiveWalkthrough) — **Tobias Rasmussen-Hale (DLP3P)**, lands in `ready_to_submit`. Tobias Rasmussen-Hale has a clean claim ready to go out the door.
- `PASS` [DLP3Q](PracticeForceOneDLP3QDeepDiveWalkthrough) — **Winifred Okonkwo-Blythe (DLP3Q)**, lands in `denial_appeal`. Winifred Okonkwo-Blythe was denied by the payer.
- `PASS` [DLP3R](PracticeForceOneDLP3RDeepDiveWalkthrough) — **Ambrose Fitzwilliam (DLP3R)**, lands in `patient_balance`. Ambrose Fitzwilliam was paid by the payer, and a patient responsibility remains.
- `PASS` [DLP3S](PracticeForceOneDLP3SDeepDiveWalkthrough) — **Lionel Ashworth-Pike (DLP3S)**, lands in `clinical_follow_up`. Lionel Ashworth-Pike has been seen and his visit is closed, but his lab result is still outstanding.
- `PASS` [DLP3T](PracticeForceOneDLP3TDeepDiveWalkthrough) — **Marguerite Sørensen-Bright (DLP3T)**, lands in `payer_response`. Marguerite Sørensen-Bright has a claim sitting with the payer.
- `PASS` [DLP3U](PracticeForceOneDLP3UDeepDiveWalkthrough) — **Everett Kowalczyk (DLP3U)**, lands in `ar_follow_up`. Everett Kowalczyk was seen six weeks ago and the claim has still not been paid.
- `PASS` [DLP5](PracticeForceOneDLP5DeepDiveWalkthrough) — **Nora Feldman (DLP5)**, lands in `patient_needs_schedule`. Nora Feldman stops by the front desk between visits to pick up her supplements — no appointment, no encounter, just retail.
- `PASS` [DLP5A](PracticeForceOneDLP5ADeepDiveWalkthrough) — **Marcus Deluca (DLP5A)**, lands in `patient_needs_schedule`. Marcus Deluca picks up two cash-and-carry prescriptions.
- `PASS` [DLP5B](PracticeForceOneDLP5BDeepDiveWalkthrough) — **Priya Raman (DLP5B)**, lands in `patient_needs_schedule`. Priya Raman pays cash prices for her own labs: an A1C, a metabolic panel and a vitamin D, straight from the office testing price list.

### Board progression — one lane per journey

- `PASS` [DLP1](PracticeForceOneDLP1DeepDiveWalkthrough) — **Eleanor Whitfield (DLP1)**, lands in `ready_for_coding`. Eleanor Whitfield, 68, arrives short of breath with two weeks of ankle swelling.
- `PASS` [PROD-MED-01](PracticeForceOnePROD-MED-01DeepDiveWalkthrough) — **Marguerite Ashford (PROD-MED-01)**, lands in `ready_for_coding`. Marguerite Ashford is 68, on Medicare with a commercial secondary.
- **`BLOCKED`** [DLP7](PracticeForceOneDLP7DeepDiveWalkthrough) — **Delia Okonkwo (DLP7)**, lands in `ready_for_coding`. Delia Okonkwo comes in for a skin lesion excision. — _1 of 19 step verbs are not implemented in this engine yet_
- `PASS` [LANE-MED-REVIEW-REGISTRATION](PracticeForceOneLANE-MED-REVIEW-REGISTRATIONDeepDiveWalkthrough) — **Delphine Okonjo (LANE-MED)**, lands in `review_registration`. She registered on the portal last night.
- `PASS` [LANE-MED-PATIENT-NEEDS-SCHEDULE](PracticeForceOneLANE-MED-PATIENT-NEEDS-SCHEDULEDeepDiveWalkthrough) — **Ambrose Whitlock (LANE-MED)**, lands in `patient_needs_schedule`. His registration was accepted and a chart exists, but no one has booked him.
- `PASS` [LANE-MED-PATIENT-SCHEDULED](PracticeForceOneLANE-MED-PATIENT-SCHEDULEDDeepDiveWalkthrough) — **Marisol Quintero (LANE-MED)**, lands in `patient_scheduled`. Booked for a future date.
- `PASS` [LANE-MED-INSURANCE-EXCEPTION](PracticeForceOneLANE-MED-INSURANCE-EXCEPTIONDeepDiveWalkthrough) — **Fenwick Adeyemi (LANE-MED)**, lands in `insurance_exception`. His coverage did not verify.
- `PASS` [LANE-MED-PATIENT-ARRIVED](PracticeForceOneLANE-MED-PATIENT-ARRIVEDDeepDiveWalkthrough) — **Rosalie Vandermeer (LANE-MED)**, lands in `patient_arrived`. She is in the waiting room.
- `PASS` [LANE-MED-READY-FOR-INTAKE](PracticeForceOneLANE-MED-READY-FOR-INTAKEDeepDiveWalkthrough) — **Corentin Basile (LANE-MED)**, lands in `ready_for_intake`. Checked in and roomed; his intake is not finished.
- `PASS` [LANE-MED-CLINICAL-FOLLOW-UP](PracticeForceOneLANE-MED-CLINICAL-FOLLOW-UPDeepDiveWalkthrough) — **Barnaby Osei (LANE-MED)**, lands in `clinical_follow_up`. His visit is over and something clinical is still owed afterwards — a result to review and a call back to him.
- `PASS` [LANE-MED-READY-FOR-CODING](PracticeForceOneLANE-MED-READY-FOR-CODINGDeepDiveWalkthrough) — **Solveig Bergstrom (LANE-MED)**, lands in `ready_for_coding`. Signed.
- `PASS` [LANE-MED-READY-TO-CLAIM](PracticeForceOneLANE-MED-READY-TO-CLAIMDeepDiveWalkthrough) — **Emmerich Vasquez (LANE-MED)**, lands in `ready_to_claim`. Coded and ready — no claim has been created yet.
- `PASS` [LANE-MED-CLAIM-NEEDS-SCRUB](PracticeForceOneLANE-MED-CLAIM-NEEDS-SCRUBDeepDiveWalkthrough) — **Philippa Nakamura (LANE-MED)**, lands in `claim_needs_scrub`. Her claim has a real defect the scrubber caught.
- `PASS` [LANE-MED-READY-TO-SUBMIT](PracticeForceOneLANE-MED-READY-TO-SUBMITDeepDiveWalkthrough) — **Thaddeus Molnar (LANE-MED)**, lands in `ready_to_submit`. Clean claim, not yet transmitted.
- `PASS` [LANE-MED-PAYER-RESPONSE](PracticeForceOneLANE-MED-PAYER-RESPONSEDeepDiveWalkthrough) — **Georgina Achebe (LANE-MED)**, lands in `payer_response`. The payer answered.
- `PASS` [LANE-MED-DENIAL-APPEAL](PracticeForceOneLANE-MED-DENIAL-APPEALDeepDiveWalkthrough) — **Leopold Castellanos (LANE-MED)**, lands in `denial_appeal`. The claim was denied.
- `PASS` [LANE-MED-AR-FOLLOW-UP](PracticeForceOneLANE-MED-AR-FOLLOW-UPDeepDiveWalkthrough) — **Wilhelmina Duarte (LANE-MED)**, lands in `ar_follow_up`. Her claim has aged past the window the payer promised.
- `PASS` [LANE-MED-PATIENT-BALANCE](PracticeForceOneLANE-MED-PATIENT-BALANCEDeepDiveWalkthrough) — **Cassius Lindqvist (LANE-MED)**, lands in `patient_balance`. Insurance settled and a balance remains that is his to pay.
- `PASS` [LANE-MED-BLOCKED-REVIEW](PracticeForceOneLANE-MED-BLOCKED-REVIEWDeepDiveWalkthrough) — **Perpetua Larsson (LANE-MED)**, lands in `blocked_review`. She did not attend.

## ReCenter Oasis LLC (MedSpa & Aesthetic Wellness Suite)

> **All 36 Pure Oasis MedSpa Journeys — 100% PASS** on both Local (`http://127.0.0.1:8080`) and Cloud (`https://practiceforceone.net`).

### Multi-Visit Staged Facial Transformations
- `PASS` [DLP-OAS-01](PracticeForceOneDLP-OAS-01Walkthrough) — **Full-Face Staged Restoration (3-Visit Longitudinal Care Arc)** (Botox -> Voluma XC -> Kysse)
- `PASS` [DLP-OAS-02](PracticeForceOneDLP-OAS-02Walkthrough) — **Longitudinal Sculptra Neocollagenesis Series (3-Visit Arc)** (4 Vials across 4 months)
- `PASS` [DLP-OAS-03](PracticeForceOneDLP-OAS-03Walkthrough) — **Morpheus8 RF Microneedling 3-Pass Package (3-Visit Arc)** (Deep Subdermal Remodeling)
- `PASS` [DLP-OAS-04](PracticeForceOneDLP-OAS-04Walkthrough) — **16-Week Medical Weight Loss & Metabolic Reset (4-Visit Arc)** (Semaglutide + InBody 770)
- `PASS` [DLP-OAS-05](PracticeForceOneDLP-OAS-05Walkthrough) — **Staged Submental Kybella Double-Chin Lipolysis (2-Visit Arc)** (Deoxycholic Acid Adipolysis)
- `PASS` [DLP-OAS-06](PracticeForceOneDLP-OAS-06Walkthrough) — **Melasma Triple-Peel Staged Depigmentation (3-Visit Arc)** (Jessner -> TCA 15% -> DiamondGlow)

### Significant Comorbidities & High-Risk Triage
- `PASS` [DLP-OAS-07](PracticeForceOneDLP-OAS-07Walkthrough) — **Therapeutic Anticoagulation (Eliquis / Apixaban 5mg BID) Dermal Filler** (Blunt 27G Cannula + 10-min pressure)
- `PASS` [DLP-OAS-08](PracticeForceOneDLP-OAS-08Walkthrough) — **Severe Neuromuscular Disease (Myasthenia Gravis) Absolute Toxin Halt** (CDIE Absolute Blocker -> RF Pivot)
- `PASS` [DLP-OAS-09](PracticeForceOneDLP-OAS-09Walkthrough) — **Severe Labile Hypertension Crisis in Rooming (BP 188/112 mmHg)** (Procedure Deferral Protocol -> MD Triage)
- `PASS` [DLP-OAS-10](PracticeForceOneDLP-OAS-10Walkthrough) — **True Type I Amide Local Anesthetic (Lidocaine) Anaphylaxis** (Preservative-Free Saline + Lidocaine-Free HA)
- `PASS` [DLP-OAS-11](PracticeForceOneDLP-OAS-11Walkthrough) — **Active Systemic Lupus Erythematosus (SLE) & Severe Photosensitivity** (Laser/IPL Lockout -> Lymphatic Pivot)
- `PASS` [DLP-OAS-12](PracticeForceOneDLP-OAS-12Walkthrough) — **Severe Keloid Diathesis & Hypertrophic Scarring History** (Deep Mechanical Lockout -> Micro-droplets)

### Financial Exceptions, POS Declines & Payment Recovery
- `PASS` [DLP-OAS-13](PracticeForceOneDLP-OAS-13Walkthrough) — **POS Card Insufficient Funds Decline & Split-Tender Payment Recovery** ($800 Card + $800 Cash)
- `PASS` [DLP-OAS-14](PracticeForceOneDLP-OAS-14Walkthrough) — **Cherry / CareCredit Financing Rejection & In-House Installment Agreement** ($1,200 Down + 2x $600 ACH)
- `PASS` [DLP-OAS-15](PracticeForceOneDLP-OAS-15Walkthrough) — **Monthly VIP Membership Auto-Debit Failure & Grace Recovery Protocol** (Expired Card SMS -> Auto-Retry)
- `PASS` [DLP-OAS-16](PracticeForceOneDLP-OAS-16Walkthrough) — **High-Value Procedure ($3,400) Fraud Alert Hold & Bank Override** (Mobile 2FA Card Release)
- `PASS` [DLP-OAS-17](PracticeForceOneDLP-OAS-17Walkthrough) — **Late Cancellation Policy Enforcement & Booking Deposit Forfeiture** ($200 Deposit Ledger Conversion)
- `PASS` [DLP-OAS-18](PracticeForceOneDLP-OAS-18Walkthrough) — **Package Pre-Payment & Multi-Visit Depletion Ledger** (DiamondGlow 3-Pack Balance Ledger)

### Targeted Facial Volumization & Micro-Cannula
- `PASS` [DLP-OAS-19](PracticeForceOneDLP-OAS-19Walkthrough) — **Tear Trough & Infraorbital Hollow Micro-Cannula** (Restylane-L 1.0 mL)
- `PASS` [DLP-OAS-20](PracticeForceOneDLP-OAS-20Walkthrough) — **Midface Malar & Zygomatic Arch Lift** (Juvéderm Voluma XC 2.0 mL)
- `PASS` [DLP-OAS-21](PracticeForceOneDLP-OAS-21Walkthrough) — **Lip Architecture, Philtral Columns & Cupid's Bow** (Restylane Kysse 1.0 mL)
- `PASS` [DLP-OAS-22](PracticeForceOneDLP-OAS-22Walkthrough) — **Nasolabial & Marionette Deep Dynamic Softening** (Restylane Defyne 1.5 mL)
- `PASS` [DLP-OAS-23](PracticeForceOneDLP-OAS-23Walkthrough) — **Jawline Angle & Mentum Retraction Profile Harmonization** (Juvéderm Volux XC 2.0 mL)
- `PASS` [DLP-OAS-24](PracticeForceOneDLP-OAS-24Walkthrough) — **Temple Hollowing & Lateral Orbital Volumization** (Juvéderm Voluma XC 1.5 mL)

### Energy Devices, Advanced Peels & IV Therapy
- `PASS` [DLP-OAS-25](PracticeForceOneDLP-OAS-25Walkthrough) — **Lumecca IPL Photofacial for Diffuse Dyschromia & Rosacea** (Fitzpatrick Skin Phototyping)
- `PASS` [DLP-OAS-26](PracticeForceOneDLP-OAS-26Walkthrough) — **1927nm Fractional Thulium Sub-Ablative Laser Resurfacing** (MTZ Photothermolysis)
- `PASS` [DLP-OAS-27](PracticeForceOneDLP-OAS-27Walkthrough) — **Medical-Grade Modified Jessner + TCA 15% Layered Chemical Peel** (Uniform Frosting Endpoint)
- `PASS` [DLP-OAS-28](PracticeForceOneDLP-OAS-28Walkthrough) — **DiamondGlow 3-in-1 Dermal Infusion + TNS Advanced Serum** (Pneumatic Extraction + Growth Factor)
- `PASS` [DLP-OAS-29](PracticeForceOneDLP-OAS-29Walkthrough) — **High-Fluence Diode Laser Hair Removal (Full Legs & Axillae)** (810nm Sapphire Contact Cooling)
- `PASS` [DLP-OAS-30](PracticeForceOneDLP-OAS-30Walkthrough) — **Myers Cocktail IV Micronutrient Infusion + Glutathione Push** (Sterile IV + 2000mg Push)

### Aesthetic Safety Gates, Refusals & Emergency Protocols
- `PASS` [DLP-OAS-31](PracticeForceOneDLP-OAS-31Walkthrough) — **Mandatory Consent Safety Blocker** (FDA Boxed Warning Refusal -> Hard Stop -> $0 Clean Exit)
- `PASS` [DLP-OAS-32](PracticeForceOneDLP-OAS-32Walkthrough) — **Emergency Hyaluronidase Infiltration (1500 USP Units Hylenex)** (Vascular Occlusion Reversal -> $0 Waiver)
- `PASS` [DLP-OAS-33](PracticeForceOneDLP-OAS-33Walkthrough) — **CDIE Retreatment Interval Gate (<12 Weeks Neurotoxin Refusal)** (Antibody Prevention Gate)
- `PASS` [DLP-OAS-34](PracticeForceOneDLP-OAS-34Walkthrough) — **Active Herpes Simplex (Cold Sore) Perioral Injection Halt** (Active Infection Lockout -> Oral Antiviral)
- `PASS` [DLP-OAS-35](PracticeForceOneDLP-OAS-35Walkthrough) — **Supervising Physician Good Faith Exam (GFE) Missing Gate & Clearance** (Midlevel GFE Lockout -> MD Sign-off)
- `PASS` [DLP-OAS-36](PracticeForceOneDLP-OAS-36Walkthrough) — **Pregnancy / Lactation Screening Gate (Absolute Contraindication Halt)** (Urine hCG+ -> Complete Lockout)

