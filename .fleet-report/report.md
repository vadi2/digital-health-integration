# Triage: digital-health-integration PR 216

## What it does
Switches the IG to the `uz.dhp.template#current` template and deletes the theme, fonts, search, copy-button, LHC-Forms and forms-renderer files and includes that the IG used to keep in `input/images/` and `input/includes/`. The forms pages now pass the IG file and the `integration-area-cs` canonical to the template's generic `forms-renderer.js`, and the changelogs gain a Documentation entry for the forms page `../null/...` 404 fix.

## Blocking for the author
None

## Mechanical fixes
None

## Other findings
- Checked against vadi2/dhp-ig-template (package `uz.dhp.template` 0.1.1, built on build.fhir.org): every deleted file exists there. The fonts, theme CSS/JS, LHC-Forms bundles, search index stubs and includes are byte-identical. `forms-renderer.js`, `ig-search.js`, `questionnaire-links.js`, `dhp-copy.js`, `fragment-header.html` and `menu.html` are generalised (data attributes instead of hard-coded integration canonicals, DOM APIs instead of innerHTML, the null-language fix, a CSP meta in menu.html). Nothing specific to this IG is lost.
- Not blocking, for awareness: the PR CI `ig-publisher` job still builds with `fhir2.base.template#1.0.0` and stubs `questionnaire-anchors.html`, so the green CI does not exercise `uz.dhp.template`. The first build that does is `release.yml` (latest publisher, `-trust-template uz.dhp.template`). `#current` also means template changes reach this IG without a PR here.
- review-dhp-pr `pr-checks.sh`: all 13 checks clean. The fsh-best-practices and fsh-modelling-guidelines reviewers found nothing (no FSH changed). The changelog entry is in all three languages and sorted correctly. SUSHI: 0 errors, 0 warnings.
