# Triage: uzinfocom-org/digital-health-integration PR 205

Head: 44b9ed8f63771913d3b01fa0082c9e74f5a8c646 (matches HEAD_OID). Bucket: **author**.

## What it does
Moves the justification for lifting a blood donor deferral early from the base Provenance's `authorization.concept.text` to the workflow-statusReason extension on the Flag, and changes the Provenance `activity` to iso-21089-lifecycle `amend`, with en/ru/uz notes and changelog entries.

## Blocking for the author
- Superseded by main: the 0.15.0 release (#217, commit 75bcb1f) already carries the same Flag extension, `amend` activity, both aliases and en/ru/uz notes, and goes further (the Provenance example is now a UZCoreProvenance, since UZ Core 0.15.0 accepts a Flag target, and the CORE-RELEASE #206 marker is gone). The 0.15.0 changelog has the matching entry. All 8 changed files conflict with main, and resolving each to main's side leaves an empty diff against main, so the PR should be closed as superseded rather than rebased.

## Mechanical fixes
None. The merge with main was aborted: the only resolution is to drop the PR's content, which is the close decision above.

## Other findings
- SUSHI on the PR head: 0 errors, 0 warnings. `pr-checks.sh upstream-main`: all 13 checks clean.
- CI ig-publisher is red on the PR head; not investigated, since main already ships the change and its own build is what matters.
