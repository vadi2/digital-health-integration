# digital-health-integration PR 9: Add UZSMIF Contract profile and related terminology

Bucket: **author**. Head before: `d1105097511b90d14d5cc29dd1f0dd4b8f7c796b` (unchanged).

## What it does

Adds a Contract profile for contracts between the State Medical Insurance Fund and healthcare or pharmacy organizations, where each term is a supplementary agreement tying the organization to a funding article, payment model and financial limits. It also adds 5 local CodeSystems with ValueSets and an example contract with two organizations.

## Blocking for the author

- Identifier systems break guidelines 2.8: `https://dhp.uz/fhir/integrations/sid/smif/contract` should be a core `sid/doc/uz/...` system with a NamingSystem, fixed in an open slice, and `term.identifier` needs a system too.
- The example's `signer[1].type` is `v3-ParticipationType#CONS`, a code that does not exist, so the IG Publisher will fail validation (no CI ran on this PR).
- Naming: core already calls the fund SHIF (`UZCoreOrganization.identifier[shifId]`, `example-organization-shif`), but this PR uses SMIF everywhere and a core-style `UZ` prefix on the profile. Pick the acronym and rename while nothing is released. The asset modelling also needs rework (same ValueSet on `asset.scope` and `valuedItem.entity`, `unitPrice` used as a period total).

## Mechanical fixes

- `c12b98c` PR commits replayed onto current main (the PR branch shares no history with main); Aliases.fsh and Rulesets.fsh conflicts resolved additively.
- `850326f` Move `UZSMIFContract.fsh` into `input/fsh/profiles/`.
- `ebc4771` Add *In development* changelog entries in en/ru/uz.

## Other findings

- Terminology quality: meaningful English codes instead of the `xxx-0001-000NN` style, and overlapping axes (`oncology-fixed` "Oncology care (fixed funding)", `reimbursement` "Reimbursement" in three CodeSystems, `fixed-payment` "Fixed payment" vs `fixed-monthly` "Fixed monthly payment").
- `author only Reference(UZCoreOrganization or Practitioner)` should use `UZCorePractitioner`.
- The example Fund organization duplicates core `example-organization-shif` with a placeholder tax ID `000000000`. The provider has no `shifId`.
- `term.offer.decision` description conflicts with its `v3-ActConsentDirective` binding. `term.offer.party 2..2` only restates subject and authority.
- No intro/notes pages and no integration page. There is also an unrelated `.gitignore` change (`Requirements-*.json`).
- SUSHI: 0 errors before and after.
