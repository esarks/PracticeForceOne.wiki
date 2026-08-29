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

## ReCenter Oasis LLC

### Full clinical day

- `— not in the last run` [STD-01](PracticeForceOneSTD-01DeepDiveWalkthrough) — **Marisol Reyes (STD-01)**, lands in `signed`. The complete cash-pay day done correctly: portal booking, intake, consent, photographs, and a neurotoxin administered on the SAFETY-GATED route with lot number and supervising provider recorded.
- `— not in the last run` [STD-02](PracticeForceOneSTD-02DeepDiveWalkthrough) — **Imogen Vasquez (STD-02)**, lands in `signed`. A returning client at her two-week review for a small touch-up.
- `— not in the last run` [STD-03](PracticeForceOneSTD-03DeepDiveWalkthrough) — **Priya Raghunathan (STD-03)**, lands in `signed`. A consultation with NO treatment.
- `— not in the last run` [STD-04](PracticeForceOneSTD-04DeepDiveWalkthrough) — **Dorothea Achterberg (STD-04)**, lands in `signed`. Full portal self-registration, email confirmed, appearing at the front desk as pending work, then accepted into a chart.
- `— not in the last run` [STD-05](PracticeForceOneSTD-05DeepDiveWalkthrough) — **Solveig Marchetti (STD-05)**, lands in `signed`. Rooming done properly: vitals, screenings, and reconciliation of the allergy and medication lists before the provider walks in.
- `— not in the last run` [STD-06](PracticeForceOneSTD-06DeepDiveWalkthrough) — **Camille Okonkwo (STD-06)**, lands in `signed`. A dermal filler visit rather than a neurotoxin — a different product class with its own consent and its own documentation burden.
- `— not in the last run` [PAY-01](PracticeForceOnePAY-01DeepDiveWalkthrough) — **Beatriz Salgado (PAY-01)**, lands in `signed`. A CASH sale at the register.
- `— not in the last run` [PAY-02](PracticeForceOnePAY-02DeepDiveWalkthrough) — **Annika Lindqvist (PAY-02)**, lands in `signed`. A CREDIT CARD sale at the terminal for a CASH-PAY practice.
- `— not in the last run` [PAY-04](PracticeForceOnePAY-04DeepDiveWalkthrough) — **Marisol Okonkwo-Reyes (PAY-04)**, lands in `signed`. A client pays for retail at the front desk and is handed a receipt.
- `— not in the last run` [PAY-03](PracticeForceOnePAY-03DeepDiveWalkthrough) — **Csilla Bartholomew (PAY-03)**, lands in `signed`. The card is DECLINED at the register and then recovered.
- `— not in the last run` [PAY-05](PracticeForceOnePAY-05DeepDiveWalkthrough) — **Delphine Auerbach (PAY-05)**, lands in `signed`. A client returns a retail item the same day and is refunded in full.
- `— not in the last run` [PAY-06](PracticeForceOnePAY-06DeepDiveWalkthrough) — **Yevgenia Thibodeaux (PAY-06)**, lands in `signed`. Someone attempts to refund more than the client ever paid.
- `— not in the last run` [RX-01](PracticeForceOneRX-01DeepDiveWalkthrough) — **Marguerite Delacroix (RX-01)**, lands in `signed`. A client on anticoagulant therapy presenting for injectables.
- `— not in the last run` [RX-02](PracticeForceOneRX-02DeepDiveWalkthrough) — **Halldóra Jónsdóttir (RX-02)**, lands in `signed`. A client on a short, benign medication list.
- `— not in the last run` [DEV-01](PracticeForceOneDEV-01DeepDiveWalkthrough) — **Delia Kowalczyk (DEV-01)**, lands in `signed`. The client reaches the treatment room but the required consent was never signed.
- `— not in the last run` [DEV-02](PracticeForceOneDEV-02DeepDiveWalkthrough) — **Rosalind Ferreira (DEV-02)**, lands in `signed`. Consent is signed but the required BEFORE photographs were never taken.
- `— not in the last run` [DEV-03](PracticeForceOneDEV-03DeepDiveWalkthrough) — **Henrike Vandermolen (DEV-03)**, lands in `signed`. A client offers her insurance card at the front desk.
- `— not in the last run` [DEV-04](PracticeForceOneDEV-04DeepDiveWalkthrough) — **Ingrid Toussaint (DEV-04)**, lands in `signed`. The injection is documented with NO lot number and NO supervising provider on the legacy path.
- `— not in the last run` [DEV-05](PracticeForceOneDEV-05DeepDiveWalkthrough) — **Yusra Delgado (DEV-05)**, lands in `signed`. The provider signs while documentation obligations are still open.
- `— not in the last run` [DEV-06](PracticeForceOneDEV-06DeepDiveWalkthrough) — **Mariana Sandoval (DEV-06)**, lands in `signed`. The client cancels.
- `— not in the last run` [DEV-08](PracticeForceOneDEV-08DeepDiveWalkthrough) — **Wilhelmina Achebe (DEV-08)**, lands in `signed`. A client with a DOCUMENTED ALLERGY to the product about to be injected.
- `— not in the last run` [DEV-09](PracticeForceOneDEV-09DeepDiveWalkthrough) — **Rosalind Ashworth (DEV-09)**, lands in `signed`. A client fills in her insurance details on the PATIENT PORTAL registration form and the front desk accepts her registration into a chart.
- `— not in the last run` [DEV-10](PracticeForceOneDEV-10DeepDiveWalkthrough) — **Aurelia Fontaine (DEV-10)**, lands in `signed`. A client discloses on her aesthetic intake that she is pregnant.
- `— not in the last run` [DEV-11](PracticeForceOneDEV-11DeepDiveWalkthrough) — **Rosamund Achebe (DEV-11)**, lands in `signed`. A client discloses an active injection-site infection on her aesthetic intake.
- `— not in the last run` [DEV-12](PracticeForceOneDEV-12DeepDiveWalkthrough) — **Ingeborg Halvorsen (DEV-12)**, lands in `signed`. A client discloses a neuromuscular disorder on her aesthetic intake.

### Registration → human review

- `— not in the last run` [LANE-01](PracticeForceOneLANE-01DeepDiveWalkthrough) — **Tomasz Wisniewski (LANE-01)**, lands in `patient_scheduled`. Booked and waiting for the day of the visit.
- `— not in the last run` [LANE-02](PracticeForceOneLANE-02DeepDiveWalkthrough) — **Nadia Benkirane (LANE-02)**, lands in `patient_arrived`. In reception.
- `— not in the last run` [LANE-03](PracticeForceOneLANE-03DeepDiveWalkthrough) — **Elowen Pritchard (LANE-03)**, lands in `ready_for_intake`. Checked in and waiting for intake.
- `— not in the last run` [LANE-04](PracticeForceOneLANE-04DeepDiveWalkthrough) — **Rafael Contreras (LANE-04)**, lands in `visit_in_progress`. With the provider now.

---

**Rerun everything** (each run rewrites its own page):

```
node bin/dlp.mjs recenter_medical_deepdive <NAME>     # by name; --all refuses on frozen practices
node bin/dlp.mjs recenter_oasis_deepdive  <NAME>
node bin/build-walkthrough-index.mjs                  # refresh this index
```
