# int PR 202: Name v2-0532 in the yes/no valueBoolean rule

## What it does
Adds HL7 v2 `v2-0532` (Expanded yes/no indicator) next to `v2-0136` (Yes/no indicator) in the new-form guide rule that strict yes/no Observation answers use `valueBoolean` rather than coded yes/no answers. One line in `docs/new-form.ru.md`; the net diff is doc-only (the first commit's skill check was dropped in the second).

## Blocking for the author
None.

## Mechanical fixes
- 056f476: merged current main (0.15.0, clean, no conflicts) so the ig-publisher check reruns on a current base.

## Other findings
- ig-publisher is red, but `docs/` is not IG Publisher input, so this diff cannot cause it. A CI rerun is all that is needed; if it stays red, the failure is on main, not in this PR.
- Content checked against tx.fhir.org: `v2-0532` does carry `Y` (Yes) and `N` (No) alongside `NI` (No Information), `UNK` (unknown), `ASKU` (asked but unknown) and others, so naming it in the rule is accurate and consistent with the next sentence (a third option needs `valueCodeableConcept`).
- No changelog entry needed (`docs/` is not published IG content). pr-checks.sh clean. FSH reviewer agents not run: the PR changes no `.fsh` file. SUSHI 0 errors before and after.
