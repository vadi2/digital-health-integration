# int PR 201: Set version-comparison to {last} explicitly

## What it does
Adds `version-comparison: "{last}"` to the `sushi-config.yaml` parameters so the IG Publisher compares the build with the latest release in the canonical `package-list.json`. One added line and a comment. No FSH, terminology, page or translation changes.

## Blocking for the author
None.

## Mechanical fixes
None.

## Other findings
- Effect only, not blocking: `{last}` is already the IG Publisher default (`PublisherIGLoader.java` adds `{last}` when no `version-comparison` is set), so this change makes the existing behaviour explicit and does not switch anything on. The commit message "Turn on version comparison" claims more than the change does; the PR title is accurate.
- The comparator skips `{last}` when it equals the IG's own version. On this PR branch (version 0.14.0, same as the latest release) no comparison renders. On main (0.15.0) it compares against 0.14.0, so it works once merged.
- The PR is 14 commits behind main but merges cleanly (GitHub reports MERGEABLE), so no merge was done. SUSHI: 0 errors, 0 warnings. `pr-checks.sh`: clean. CI: versions, sushi and ig-publisher all green.
- FSH reviewer agents not run: the diff has no FSH files, so they have nothing to review.
- No changelog entry needed: a build setting is not an artifact change, and earlier publisher config changes have no entries either.
