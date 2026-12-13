## What it does

Adds a `UZSMIFContract` profile on `Contract` for agreements between the state insurance fund and healthcare or pharmacy organizations. Each `term` is a supplementary agreement tied to a funding article, with a payment model and financial limits in `term.asset`. Five local CodeSystem/ValueSet pairs come with it (contract type, party role, funding article, payment model, asset scope), plus one example contract with an oncology centre and two example organizations.

Build: SUSHI 0 errors. The IG Publisher ran on the PR head and reported 36 errors and 19 warnings. Most of them come from the outdated base: 20 errors are canonical-URL errors on the new `terminology.dhp.uz` artifacts, which the base's 0.1.0 config does not handle, plus the root-scripts error and `file://` links from core 0.4.0. One error belongs to this PR: unknown code `CONS`. A build of the PR merged onto current `main` was killed by the out-of-memory killer during the Jekyll step and produced no QA output.

![](shot-1.png)
*shot-1.png: profile page, with the identifier fixed to a system outside the core `sid` pattern*

![](shot-2.png)
*shot-2.png: payment model code system. `fee-for-service` is "Оплата за случай" (per case) in Russian*

![](shot-3.png)
*shot-3.png: example contract with the oncology centre*

## Mechanical fixes applied

- Sentence-case Titles on the 5 SMIF CodeSystems and ValueSets (modelling guidelines §5.3).
- Removed cardinalities that are identical to base R5 `Contract` (legalState, author, title, term.offer, term.offer.party.role, term.asset.* and others), keeping MS flags and `^short` (§4).
- `Contract.author` now targets `UZCorePractitioner` instead of base `Practitioner` (§4, reference target profiles).

## Feedback

- **Branch is 159 commits behind `main` and conflicts with it.** `input/fsh/Rulesets.fsh` is added as a new file, but `main` already has it (with `IntegrationsValueSet`), and `Aliases.fsh` conflicts too. After rebasing, follow the current layout: the profile goes in `input/fsh/profiles/`, ValueSets use `IntegrationsValueSet`, and the PR needs changelog entries in en/ru/uz plus `StructureDefinition-<id>-intro.md`/`-notes.md` (§5.7). The `.gitignore` rule for `Requirements-*.json` contradicts `main`, which commits `Requirements-fromNarrative.json`.
- **The identifier system breaks §2.8.** `https://dhp.uz/fhir/integrations/sid/smif/contract` is outside the `https://dhp.uz/fhir/core/sid/{namespace}/{country}/{type}` pattern and has no NamingSystem, so QA cannot resolve it. A contract number belongs in the `doc` namespace (for example `.../sid/doc/uz/...`), and the NamingSystem should be added first. Moving identifier systems after release is a past breaking change (integrations 0.10.0).
- **The fund's name differs from UZ Core.** Core calls it the State Health Insurance Fund (SHIF), with NamingSystem `uzb-shif` and organization identifier system `$organization-shif-id-system`; in Uzbek it is DTSJ, "Davlat tibbiy sug'urta jamg'armasi". This PR uses "State Medical Insurance Fund"/SMIF and "Davlat tibbiy sug'urta fondi", and puts `smif` into every canonical id. Renaming those later is breaking, so settle the name before merge.
- **`fee-for-service` means different things in each language.** It is "Fee for service" in en and "Ko'rsatilgan xizmat uchun to'lov" in uz, but "Оплата за случай" (per-case payment) in ru. These are different payment models, and the example's "volume limit, 500 cases" suggests per-case was meant.
- **The example signers use the wrong code system.** `signer.type` uses `v3-ParticipationType#AUT`/`#CONS`. `CONS` does not exist there, which is a QA error. Both codes are also outside `Contract.signer.type`'s preferred `contract-signer-type` ValueSet, so use codes from that ValueSet instead.

## Questions for the author

- Do the funding articles overlap with core `CoverageTypeCS` (`covtp-0001-*`)? For example, `inpatient-preferential` looks like `covtp-0001-00002` "DTSJ Imtiyozli toifaga kiruvchi bemorlarni davolash (PQ-5199-son)". If they overlap, reuse the core codes rather than mint parallel ones.
- Is the list of funding articles complete? The profile binds it `required`, but the CodeSystem says "the list is extensible". If articles are added during the year, `extensible` may be more honest.
- `pharmacy-reimbursement` (contract type), `drug-reimbursement` (funding article) and `reimbursement` (payment model) overlap. Are all three needed, or is one derived from another?
- Should the fund's example Organization carry its real identifier (SHIF or STIR) instead of the placeholder tax ID `000000000`?
