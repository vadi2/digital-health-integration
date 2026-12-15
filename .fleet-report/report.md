# Triage: digital-health-integration PR 215

## What it does
Rewrites the theme scripts `input/images/dhp-copy.js` (copy button icons) and `input/images/ig-search.js` (search results table and type chips) to build their markup with DOM APIs and text nodes instead of `innerHTML` string concatenation, and drops the now unused `esc()` helper. No FSH, page content or build config changes.

## Blocking for the author
None

## Mechanical fixes
None

## Other findings
- Checked the rewrite against the old markup: the "All" chip still gets `aria-pressed` (type defaults to `''`), the chip click handler still finds the button through `closest('button')`, and `&#8594;` became a literal `→` in a file that is already UTF-8. Both files parse cleanly.
- One small behaviour change, an improvement: a ConceptMap or code row with no comment or details now shows an empty cell instead of the text `undefined`.
- No changelog entry: the search and the theme have already been released (0.13.0 and 0.14.0) and the change is not visible to readers, so none is needed.
- No `innerHTML` is left in the repo's own scripts (the vendored `lforms-*` files are out of scope).
- `pr-checks.sh` clean; SUSHI 0 errors, 0 warnings; CI green; no conflicts with main.
