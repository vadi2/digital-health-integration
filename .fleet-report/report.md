## What it does

Extends the Form 096 (maternity medical record) and Form 097 (newborn development record) mappings, terminology and examples for the DMED integration. Form 096 newborns become panel Observations on the mother. Since the last review, both documents are sent as `final` once the record is closed, with `amended` for later revisions. Form 097 for a live-born child is sent only after the child is linked to a patient with a PINFL. Stillborn children, and live-born children who die before that link, are sent with a temporary MRT identifier and `Patient.deceased[x]`. Changed Form 096 terminology titles and descriptions were also aligned with the guidelines.

## Earlier feedback

- Newborn as a separate Patient, pulled from DMED once the child has a PINFL, with no temporary records (form-096-mapping thread, last reply 2026-12-10): **partly**. Form 097 now sends a live-born child only after the PINFL link. Form 096 still sends no newborn Patient. Form 097 still creates temporary MRT-identified Patients for stillborn children and for live-born children who die before the link. That goes against "no temporary records".
- Remove internal DMED field names (`newborn_cards.died_at`, `newborn_children.death_time`) from the Form 097 "died" row: **addressed**.
- Replace `newborn_children.id` with "internal identifier of the newborn in the sending system": **addressed**.
- Amniotic fluid: "when DMED keeps text" changed to free-text wording: **addressed**.
- Move the DMED fetal presentation value table into a ConceptMap and list only the SNOMED CT codes on the page: **addressed** (`dmed-form-096-fetal-presentation-cm`).

## Build

SUSHI: 0 errors, 0 warnings. IG Publisher QA (`output/qa.json`): 9 errors, 425 warnings, 8357 hints. Upstream main built the same way gives the same 9 errors and the same 423 error/warning messages from `qa-messages.py`, so this PR introduces no new QA errors or warnings. The existing errors are `path-image-source` IG parameters, the screening-risk-match examples, `dmed-form-066-payment-type-cm` and the iccc-3 version in `cancer-condition-example`. The Form 097 newborn-development bundle (42) and the Form 096 maternity bundle (2) already carry `SCT_OBSERVATION_CODE_FINDING` warnings on main.

## Mechanical fixes applied

- Sentence-case Titles (modelling guidelines §5.3) for the two changed terminology artifacts the author's alignment commit missed: `labor-delivery-and-newborn-code-vs` ("Form 096 labor, delivery and newborn") and `form111-general-observation-code-cs` ("Form 111 general observation").

## Feedback

**Temporary newborn records contradict the agreed decision.** The decision in the review thread was a newborn Patient only once DMED has a PINFL, with no temporary records. The latest commits still send an MRT-only Patient for stillborn children and for live-born children who die before the link, and later revisions merge the PINFL into that record. Confirm with Vadim/Tolibjon that these two exceptions are part of the agreement. If not, decide how a stillbirth is reported without a Form 097 Patient, for example only in Form 096.

## Questions for the author

- An antepartum stillbirth died before delivery, but the mapping (and `example-form-097-antepartum-stillbirth`) puts the time of birth in `deceasedDateTime`. Is that the agreed convention, or should the estimated time of intrauterine death be used, or `deceasedBoolean` when it is unknown?
- The Form 097 minimal example's newborn (born 2026-08-16) reuses the PINFL `50106260100012`. That PINFL encodes 1 June 2026, the birth date of the main Form 097 example. Should it be a PINFL that matches the 16 August birth?

![Form 097 mapping: sending rules and newborn Patient rows](shot-1.png)
*shot-1.png: Form 097 mapping, the new "when Form 097 is sent" rules and the newborn Patient identifier, `active` and `deceased[x]` rows.*

![Form 097 mapping: died row](shot-2.png)
*shot-2.png: Form 097 "died" row, now pointing to `Patient.deceased[x]`.*

![Antepartum stillbirth bundle: document subject](shot-3.png)
*shot-3.png: antepartum stillbirth example, the stillborn child as a Patient with a temporary MRT identifier and deceased date (the blocking point under Feedback).*
