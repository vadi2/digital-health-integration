# Triage: digital-health-integration PR 217 "Prepare 0.15.0"

Note: the PR is already squash-merged into upstream main as 75bcb1f, with a tree identical to the PR head 5599d5c. The fixes below apply cleanly on top of main as a follow-up.

## What it does
Releases 0.15.0 against UZ Core 0.15.0: it bumps the versions, removes the CORE-RELEASE #200 and #213 stopgaps (the ambulance call card number becomes a `callCardNumber` identifier slice), moves the lifted-deferral Provenance example to UZ Core Provenance with the justification in the Flag's workflow-statusReason extension, and finalises the changelog. It also lets the versions check accept `Fixes #N` issues in the prepare-release PR description.

## Blocking for the author
- PrescriptionProvenance still derives from base Provenance "because UZ Core Provenance does not yet allow MedicationRequest" as a target, but core 0.15.0 allows every target it uses. To rebase, `example-prescription-signature` needs `signature.type[nationalType]` from `signature-type-vs` (`biometricAuth` Biometric authentication, `soliqAuth` Soliq authentication). Otherwise reword the reason in the FSH and in the en/ru/uz pages.
- The Blood Donor Eligibility Flag intro's Must Support list leaves out the inherited `statusReason` extension, which the notes page now tells implementers to use.

## Mechanical fixes
- b499649: reset `### In development` to `(No changes yet)` in en/ru/uz changelogs (RELEASING.md step 1).
- 812eca5: ambulance mapping row now names `identifier[callCardNumber]` (en/ru/uz).
- e257344: CapabilityStatement anchors moved to the core 0.15.0 positions (21 links on 7 pages in 3 languages; checked against the published core page).

## Other findings
- pr-checks.sh: all 13 checks clean. SUSHI: 0 errors, 0 warnings before and after the fixes. CI was green.
- I could not read the PR description (no GitHub API access). The versions check passed, so `Fixes #200` and `Fixes #213` were presumably there.
