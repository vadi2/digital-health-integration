# Triage: digital-health-integration PR 109 (bucket: author)

## What it does
Reworks the released sick leave model (CarePlan, Observation, RelatedPerson, new SickLeaveCondition, terminology and pages) to match the DHP sick leave API v3: API mnemonic codes replace the national codes, nine code systems and value sets and two extensions are removed, and the pages gain a full API-to-FHIR mapping.

## Blocking for the author
- `CarePlan-SickLeave.fsh:17` has `obeys slcp-1`, but no `slcp-1` invariant is defined. This is the only SUSHI error left and it keeps all three CI jobs red. The rule is already written in the status `^short` (opened/extended with active, closed with completed, cancelled with revoked).
- Released 0.15.0 artifacts are deleted rather than retired, and the same canonicals are reused with new codes. This goes against transition rules 2 and 5. The changelog has no old-to-new table, and statuses `emdoc-0002-*` plus seven reasons have no stated equivalent, for example `emdoc-0001-0004` "Ishlab chiqarishda yuz bergan baxtsiz hodisa" and `emdoc-0001-0007` "Kasbiy kasallik".
- Data loss to confirm: the kinship degree is gone, and `RelatedPerson.relationship` is neither Must Support nor populated in any example. Also, `familyDiagnosis` is `0..2` with no way to tell the preliminary diagnosis from the final one.

## Mechanical fixes
- e0c97cc: merged main. Resolved the CarePlan and Rulesets conflicts and moved the PR's Breaking changes out of the released 0.15.0 section into a new In development section in en/ru/uz.
- f707bcb: moved the Form 003 and 111 sick leave examples and mapping pages to `SL` "Sick Leave", `DIS` "Disease", `MAT` "Maternity Leave", `identifier[code]` and workflow status `closed` "Yopiq". SUSHI errors went from 10 to 1.
- 8551ecc: dropped three terminology baseline entries made stale by the removed supplements.
- 8448dee: changed the English designation of `INJ` from "Temporary Disability" to "Injury with temporary loss of work capacity".
- 16bc23d: `SickLeaveDiagnosisStatusVS` now links the core `condition-verification-status-cs` supplement.
- d453836: added a changelog line (en/ru/uz) for the `SickLeaveRelatedPerson.patient` narrowing to UZ Core Patient.
- 7e54ea0: profile title is now "Sick Leave RelatedPerson".

## Other findings
- The `SickLeaveDiagnosisStatusVS` required binding drops `refuted` and `entered-in-error`. It needs a stated reason.
- `SickLeaveRelatedPerson` should derive from `UZCoreRelatedPerson`, which brings in `identifier 1..*`. Does the API send an identifier?
- The `addresses` slicing combines an exists discriminator with a value discriminator. Check IG Publisher QA once `slcp-1` is defined.
- None of the sick leave profiles has a Quick Start notes page (guidelines 5.7).
- Observation code SNOMED CT 224459001 "On sick leave from work" is active. CI's `versions` job fails only because SUSHI fails: its two check scripts pass on this branch.
