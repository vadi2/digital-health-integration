## What it does

Updates the DHIS tuberculosis code systems and their ConceptMaps. It lowercases the published `Tub002-*`/`Tub003-*` codes to `tub002-*`/`tub003-*`, and changes the drug-susceptibility concentrations from mg/mL to µg/mL (Levofloxacin 2.0→1.0, Prothionamide 2.5→2.0). It also relabels several component codes (`tub004-0001..0004`, `0023`, `0031`) and adds a new result code `tub003-0050` "Low MIC resistant".

Note: Vadim's earlier comments couldn't be fetched from this session (GitHub API access to the upstream repo was blocked), so this is a full review of the PR as it stands. The PR has no commits since that feedback.

## Mechanical fixes applied

None

## Feedback

- **Breaking changes with no changelog entry.** `Tub002-0001..0011` and `Tub003-*` were published in 0.9.0 and 0.10.0, and DHIS sends them that way; lowercasing them renames every code. The relabels also change what published codes mean: `tub004-0004` "FQL low MIC result" becomes "Xpert MTB/XDR - AMK", `tub004-0031` "CM/AS isolate identification" becomes "CAP", and `tub004-0023` "Isoniazid ↑MIC" becomes plain "Isoniazid". Each of these needs a "Breaking changes" entry in `changelog.md` (en/ru/uz), or should be a new code rather than a redefinition.
- **Concentration fix is only partly done.** `tub004-0007` Rifampicin and `tub004-0014` Gatifloxacin still say mg/mL in all three languages and in the LOINC ConceptMap, so the code system now mixes units for the same kind of test.
- **Russian designations are broken.** `tub004-0023` "Изoниazid" and `tub004-0024` "Изoниazid ↓MИK" mix Latin and Cyrillic letters, so they render wrong and break text search. `tub004-0001..0004` and `0031` now have English-only text ("Xpert MTB/XDR - INH", "CAP") as their ru and uz labels.
- **The tuberculosis page still uses the old codes.** `dhis-tuberculosis.md` (en/ru/uz) still cites `Tub002-0007`, `Tub003-0008`, `Tub004-0008` and the old "0.1 mg/mL" label, so implementers who copy from the page will send codes that no longer exist.

No new build errors: all 35 QA errors are pre-existing (heading levels on form mapping pages, committed scripts, screening questionnaire constraints). The DHIS ConceptMap warnings are from mappings this PR does not change.

## Questions for the author

- WHO's MGIT critical concentration for prothionamide is 2.5 µg/mL. What is the source for 2.0, and is it the concentration Uzbek labs actually use?
- What should `tub004-0001..0004` mean now: the drug target that Xpert MTB/XDR reports (INH, ETH, FQL, AMK), or the high/low-MIC result they meant before? Will existing DHIS data still be sent with these codes?
- Does "CAP" (`tub004-0031`) mean capreomycin? If so, it duplicates the existing AMK/KAN/CAP components, and the old CM/AS isolate-identification concept is lost.

![](shot-1.png)
`shot-1.png`: the component code system after the PR. Rifampicin (0007) and Gatifloxacin (0014) still say mg/ml, and 0001–0004 now have Xpert MTB/XDR labels.

![](shot-2.png)
`shot-2.png`: the test code system after the PR, with the previously published `Tub002-*` codes now lowercase.
