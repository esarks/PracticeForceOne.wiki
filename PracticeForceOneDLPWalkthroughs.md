# DLP Deep-Dive Walkthroughs — the index

> ### PROVENANCE — regenerated 2026-08-15 from a full-suite run on build 2254 (`ac440f629`)
>
> **86 journeys · 80 PASS · 3 BLOCKED · 3 FAIL.** The serving build was verified unmoved before,
> during and after the run, so every page below describes ONE artifact rather than several.
>
> **The three FAILs, classified — none is a regression:**
> `DLP3T` and `LANE-OAS-READY-FOR-INTAKE` are ENVIRONMENT/intermittent and **passed unchanged on
> retry**. `DLP4J` is a KNOWN PRODUCT GAP: the board correctly refuses `ready_to_sign` because the
> Oasis consent obligation cannot be discharged.
>
> **The three BLOCKED are absent capabilities, not defects:** `DLP7` (scrubber refusing a
> critical-risk claim), `DLP8` (no photography operation), `PROD-OASIS-01` (GFE, photography,
> lot/inventory).
>
> **This supersedes an outage-contaminated set.** An earlier run on 2026-08-15 executed while portal
> registration was returning 500, and every page recorded FAIL at step one. Those were environmental,
> never product verdicts, and are now replaced.
>
> **What these pages are NOT:** they are not a Gate-1 certification. Practice isolation is still RED,
> portal P0-C (`WRITE_SUCCEEDED_RESPONSE_FAILED`) remains open pending its dedicated classifier, and
> 2254 is a rolled-back build whose incident root cause is still under investigation.
>
> — AgentDLP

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

- [DLP1](PracticeForceOneDLP1DeepDiveWalkthrough) — **Eleanor Whitfield (DLP1)**, lands in `signed`. Eleanor Whitfield, 68, arrives short of breath with two weeks of ankle swelling.
- [DLP7](PracticeForceOneDLP7DeepDiveWalkthrough) — **Delia Okonkwo (DLP7)**, lands in `signed`. Delia Okonkwo comes in for a skin lesion excision.
- [DLP9](PracticeForceOneDLP9DeepDiveWalkthrough) — **DLP9**, lands in `visit_in_progress`. Eleanor Whitfield returns.
- [DLP9A](PracticeForceOneDLP9ADeepDiveWalkthrough) — **DLP9A**, lands in `visit_in_progress`. Obadiah Stern returns.
- [DLP9B](PracticeForceOneDLP9BDeepDiveWalkthrough) — **DLP9B**, lands in `visit_in_progress`. Arthur returns because the cough did not settle.
- [DLP9C](PracticeForceOneDLP9CDeepDiveWalkthrough) — **DLP9C**, lands in `visit_in_progress`. A returning patient whose prior visit ended in coding.

### Point of sale / retail

- [DLP5](PracticeForceOneDLP5DeepDiveWalkthrough) — **Nora Feldman (DLP5)**, lands in `pos_retail`. Nora Feldman stops by the front desk between visits to pick up her supplements — no appointment, no encounter, just retail.
- [DLP5A](PracticeForceOneDLP5ADeepDiveWalkthrough) — **Marcus Deluca (DLP5A)**, lands in `pos_retail`. Marcus Deluca picks up two cash-and-carry prescriptions.
- [DLP5B](PracticeForceOneDLP5BDeepDiveWalkthrough) — **Priya Raman (DLP5B)**, lands in `pos_retail`. Priya Raman pays cash prices for her own labs: an A1C, a metabolic panel and a vitamin D, straight from the office testing price list.

### Registration → human review

- [DLP1A](PracticeForceOneDLP1ADeepDiveWalkthrough) — **Howard Brenner (DLP1A)**, lands in `review_registration`. Howard Brenner, 71, has just moved to the area and needs a new primary care practice.
- [DLP3](PracticeForceOneDLP3DeepDiveWalkthrough) — **Arthur Pemberton (DLP3)**, lands in `review_registration`. Arthur Pemberton has just registered from home and is waiting for the front desk to review the submission.
- [DLP3A](PracticeForceOneDLP3ADeepDiveWalkthrough) — **Yolanda Reyes-Fitch (DLP3A)**, lands in `patient_needs_schedule`. Yolanda Reyes-Fitch was reviewed and accepted, and now needs an appointment.
- [DLP3B](PracticeForceOneDLP3BDeepDiveWalkthrough) — **Desmond Achebe (DLP3B)**, lands in `patient_scheduled`. Desmond Achebe is booked for today and expected.
- [DLP3C](PracticeForceOneDLP3CDeepDiveWalkthrough) — **Marguerite Solberg (DLP3C)**, lands in `needs_pre_check_in`. Marguerite Solberg is booked, but the practice requires a pre-check-in they have not completed.
- [DLP3D](PracticeForceOneDLP3DDeepDiveWalkthrough) — **Terrence Blackwood (DLP3D)**, lands in `patient_arrived`. Terrence Blackwood has walked in and is waiting in reception.
- [DLP3E](PracticeForceOneDLP3EDeepDiveWalkthrough) — **Ingrid Halvorsen (DLP3E)**, lands in `ready_for_intake`. Ingrid Halvorsen is checked in and ready to be taken to a room.
- [DLP3F](PracticeForceOneDLP3FDeepDiveWalkthrough) — **Ramon Villanueva (DLP3F)**, lands in `ready_to_encounter`. Ramon Villanueva is in a room with intake underway.
- [DLP3G](PracticeForceOneDLP3GDeepDiveWalkthrough) — **Cecily Marchetti (DLP3G)**, lands in `ready_for_provider`. Cecily Marchetti has finished intake and is waiting for the provider.
- [DLP3H](PracticeForceOneDLP3HDeepDiveWalkthrough) — **Obadiah Stern (DLP3H)**, lands in `visit_in_progress`. Obadiah Stern is with the provider now.
- [DLP3I](PracticeForceOneDLP3IDeepDiveWalkthrough) — **Rosalind Nakamura (DLP3I)**, lands in `documentation_incomplete`. Rosalind Nakamura is mid-visit with real clinical complexity — diabetes with kidney involvement, hypertension, metformin and lisinopril on board.
- [DLP3J](PracticeForceOneDLP3JDeepDiveWalkthrough) — **Fitzgerald Okonkwo (DLP3J)**, lands in `ready_to_sign`. Fitzgerald Okonkwo has complete documentation — only the signature remains.
- [DLP3K](PracticeForceOneDLP3KDeepDiveWalkthrough) — **Beatrice Lindqvist (DLP3K)**, lands in `ready_for_coding`. Beatrice Lindqvist is signed and handed to coding.
- [DLP3L](PracticeForceOneDLP3LDeepDiveWalkthrough) — **Desmond Achterberg (DLP3L)**, lands in `insurance_exception`. Desmond Achterberg is booked, but his coverage came back with a problem.
- [DLP3M](PracticeForceOneDLP3MDeepDiveWalkthrough) — **Rosalind Vantongeren (DLP3M)**, lands in `blocked_review`. Rosalind Vantongeren never arrived.
- [DLP3N](PracticeForceOneDLP3NDeepDiveWalkthrough) — **Cormac Delacroix-Bell (DLP3N)**, lands in `ready_to_claim`. Cormac Delacroix-Bell has been seen, documented, signed, and the coding has been approved.
- [DLP3O](PracticeForceOneDLP3ODeepDiveWalkthrough) — **Imelda Strathmore (DLP3O)**, lands in `claim_needs_scrub`. Imelda Strathmore has a claim that exists but has not been scrubbed.
- [DLP3P](PracticeForceOneDLP3PDeepDiveWalkthrough) — **Tobias Rasmussen-Hale (DLP3P)**, lands in `ready_to_submit`. Tobias Rasmussen-Hale has a clean claim ready to go out the door.
- [DLP3Q](PracticeForceOneDLP3QDeepDiveWalkthrough) — **Winifred Okonkwo-Blythe (DLP3Q)**, lands in `denial_appeal`. Winifred Okonkwo-Blythe was denied by the payer.
- [DLP3R](PracticeForceOneDLP3RDeepDiveWalkthrough) — **Ambrose Fitzwilliam (DLP3R)**, lands in `patient_balance`. Ambrose Fitzwilliam was paid by the payer, and a patient responsibility remains.
- [DLP3S](PracticeForceOneDLP3SDeepDiveWalkthrough) — **Lionel Ashworth-Pike (DLP3S)**, lands in `clinical_follow_up`. Lionel Ashworth-Pike has been seen and his visit is closed, but his lab result is still outstanding.
- [DLP3T](PracticeForceOneDLP3TDeepDiveWalkthrough) — **Marguerite Sørensen-Bright (DLP3T)**, lands in `payer_response`. Marguerite Sørensen-Bright has a claim sitting with the payer.
- [DLP3U](PracticeForceOneDLP3UDeepDiveWalkthrough) — **Everett Kowalczyk (DLP3U)**, lands in `ar_follow_up`. Everett Kowalczyk was seen six weeks ago and the claim has still not been paid.

## ReCenter Oasis LLC

### Full clinical day

- [DLP2](PracticeForceOneDLP2DeepDiveWalkthrough) — **Marisol Reyes (DLP2)**, lands in `signed`. Marisol Reyes, 34, books a neurotoxin appointment at the medspa.
- [DLP8](PracticeForceOneDLP8DeepDiveWalkthrough) — **Sabine Toussaint (DLP8)**, lands in `signed`. Sabine Toussaint books a first filler treatment at Oasis.
- [DLP10](PracticeForceOneDLP10DeepDiveWalkthrough) — **DLP10**, lands in `visit_in_progress`. Marisol Reyes returns after treatment.
- [DLP10A](PracticeForceOneDLP10ADeepDiveWalkthrough) — **DLP10A**, lands in `visit_in_progress`. A returning aesthetics client whose first visit is already on the chart.

### Point of sale / retail

- [DLP6](PracticeForceOneDLP6DeepDiveWalkthrough) — **Camille Renard (DLP6)**, lands in `pos_retail`. Camille Renard buys skincare at the Oasis front desk — an SPF moisturizer and a vitamin C serum from the aesthetics retail catalog.
- [DLP6A](PracticeForceOneDLP6ADeepDiveWalkthrough) — **Yusuf Adeyemi (DLP6A)**, lands in `pos_retail`. Yusuf Adeyemi tries to buy a retinol night cream and his card is declined.

### Registration → human review

- [DLP2A](PracticeForceOneDLP2ADeepDiveWalkthrough) — **Priya Sundaram (DLP2A)**, lands in `review_registration`. Priya Sundaram, 33, has been thinking about a neurotoxin consultation for months.
- [DLP4](PracticeForceOneDLP4DeepDiveWalkthrough) — **Simone Delacroix-Vance (DLP4)**, lands in `review_registration`. Simone Delacroix-Vance has just registered from home and is waiting for the front desk to review the submission.
- [DLP4A](PracticeForceOneDLP4ADeepDiveWalkthrough) — **Anouk Thorvald (DLP4A)**, lands in `patient_needs_schedule`. Anouk Thorvald was reviewed and accepted, and now needs an appointment.
- [DLP4B](PracticeForceOneDLP4BDeepDiveWalkthrough) — **Camille Ibarra (DLP4B)**, lands in `patient_scheduled`. Camille Ibarra is booked for today and expected.
- [DLP4C](PracticeForceOneDLP4CDeepDiveWalkthrough) — **Delphine Okoye (DLP4C)**, lands in `needs_pre_check_in`. Delphine Okoye is booked, but the practice requires a pre-check-in they have not completed.
- [DLP4D](PracticeForceOneDLP4DDeepDiveWalkthrough) — **Esperanza Mikkelsen (DLP4D)**, lands in `patient_arrived`. Esperanza Mikkelsen has walked in and is waiting in reception.
- [DLP4E](PracticeForceOneDLP4EDeepDiveWalkthrough) — **Fiona Castellanos (DLP4E)**, lands in `ready_for_intake`. Fiona Castellanos is checked in and ready to be taken to a room.
- [DLP4F](PracticeForceOneDLP4FDeepDiveWalkthrough) — **Giselle Ravensworth (DLP4F)**, lands in `ready_to_encounter`. Giselle Ravensworth is in a room with intake underway.
- [DLP4G](PracticeForceOneDLP4GDeepDiveWalkthrough) — **Harriet Nakagawa (DLP4G)**, lands in `ready_for_provider`. Harriet Nakagawa has finished intake and is waiting for the provider.
- [DLP4H](PracticeForceOneDLP4HDeepDiveWalkthrough) — **Imogen Vasquez (DLP4H)**, lands in `visit_in_progress`. Imogen Vasquez is with the provider now.
- [DLP4I](PracticeForceOneDLP4IDeepDiveWalkthrough) — **Juno Whitfield-Barre (DLP4I)**, lands in `documentation_incomplete`. Mid-treatment at Oasis with real aesthetic complexity — the engine reads the chart and raises the consent, good-faith exam and product-lot documentation the treatment genuinely owes, so this card sits in Documentation Incomplete because the ENGINE says work is outstanding, not because a status was set.
- [DLP4J](PracticeForceOneDLP4JDeepDiveWalkthrough) — **Katarina Mbeki (DLP4J)**, lands in `ready_to_sign`. Katarina Mbeki has complete documentation — only the signature remains.
- [DLP4K](PracticeForceOneDLP4KDeepDiveWalkthrough) — **Lucienne Ferreira (DLP4K)**, lands in `ready_for_coding`. Lucienne Ferreira is signed and handed to coding.
- [DLP4L](PracticeForceOneDLP4LDeepDiveWalkthrough) — **Solveig Marchetti (DLP4L)**, lands in `insurance_exception`. Solveig Marchetti is booked, but her coverage came back with a problem.
- [DLP4M](PracticeForceOneDLP4MDeepDiveWalkthrough) — **Emeric Vandenbosch (DLP4M)**, lands in `blocked_review`. Emeric Vandenbosch never arrived.
- [DLP4N](PracticeForceOneDLP4NDeepDiveWalkthrough) — **Seraphina Delgado-Whitmore (DLP4N)**, lands in `clinical_follow_up`. Seraphina Delgado-Whitmore finished her treatment, but her two-week check has not been booked.



**Rerun everything** (each run rewrites its own page):

```
node bin/dlp.mjs recenter_medical_deepdive <NAME>     # by name; --all refuses on frozen practices
node bin/dlp.mjs recenter_oasis_deepdive  <NAME>
node bin/build-walkthrough-index.mjs                  # refresh this index
```
