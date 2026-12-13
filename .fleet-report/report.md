## What it does

Rebuilds the sick leave model to match DHP sick leave API v3. The CarePlan now carries the certificate number in `identifier[code]` (1..1), uses the API's `type`/`status`/`reason` codes, and gains `incapacityPeriod` and `headPractitioner` extensions. Diagnoses become a new `SickLeaveCondition` profile; a family member's diagnosis goes in a new `addresses[familyDiagnosis]` slice. Observation components shrink to three, and seven sick-leave code systems and value sets are removed. It adds en/ru/uz pages, profile intros, diagrams, new examples and a "Breaking changes" changelog entry.

## Earlier feedback

- **FMC diagnosis recorded as a Condition of the worker** (2026-10-21, `SickLeaveExamples.fsh`; Condition.subject cannot point to the mother, so code the family member's ICD-10 diagnosis in `addresses.concept` and rework the slicing so it doesn't fall into `reason`): **addressed** in 43648dc. The new `addresses[familyDiagnosis]` slice is discriminated by `exists:reference` plus `concept.coding.system`, and the family-care example now uses it.

## Mechanical fixes applied

None.

## Feedback

- **The build is broken: 10 SUSHI errors and about 27 of the 36 QA errors come from this PR.** On `upstream-main`, SUSHI reports 0 errors.
  - `CarePlan-SickLeave.fsh:17` has `* obeys slcp-1`, but no `slcp-1` invariant is defined anywhere. Either define it (named `uzcore-…` per modelling-guidelines §2.6) or drop the line.
  - The existing Form 003 (`careplan-003-sick-leave`) and Form 111 (`careplan-111-prenatal-leave`, `careplan-111-postpartum-leave`) CarePlan examples still use codes and paths this PR removes:
    - `mserv-0005-00001`, `emdoc-0001-0001/0005`
    - workflow status `completed`
    - `identifier` outside the `code` slice
    - a PractitionerRole `contributor`

    `form-003-mapping.md` and `form-111-mapping.md` also still document the old codes. All of these need moving to the new codes in this PR.
- **The branch is far behind main and conflicts with it.** It is 45 commits behind and `CarePlan-SickLeave.fsh` conflicts, because main moved the parent to `UZCoreCarePlan` and widened `contributor`/`custodian`. The branch also still builds as version 0.12.1, while the sick leave artifacts it changes already shipped in 0.13.0/0.14.0. After merging main:
  - Re-check that the Breaking changes entry sits under "In development".
  - The entry says `contributor`/`custodian` change from base types. Since 0.14.0 they already allow UZ Core PractitionerRole, Organization and CareTeam, so the entry should say those targets are being removed.
- **Wrong English designation.** In `CarePlanReasonCS`, `#INJ` "Temporary Disability" doesn't match the uz/ru meaning ("injury causing temporary loss of work capacity"). It should read something like "Injury with temporary loss of work capacity".

## Questions for the author

- The reason code system drops seven reasons that were published in 0.14.0 and is bound `required`. These include occupational accident, occupational disease, child under 14, disabled child and other conditions (poisoning, procedures). Does the sick leave service really never issue certificates for these, for example ones migrated from earlier records? If it does, keep them, retired or still valid, so older certificates still validate.
- `MSEC` ("Направление в МСЭК") is added as a sick leave document category. Is a referral to the medical and social expert commission (МСЭК) really a type of certificate of incapacity in the API, or is it an outcome or step of a sick leave? If it's the latter, it would fit better as a status or a separate resource.

## Screenshots

- `shot-1.png`: new data flow diagram on the Sick Leave page (order of writes for opening, extending, closing and reading).
- `shot-2.png`: the "From the API response to FHIR" side-by-side mapping section.
- `shot-3.png`: the reworked Sick Leave CarePlan profile (new extensions, `identifier[code]`, and `addresses` slices with `familyDiagnosis`).
