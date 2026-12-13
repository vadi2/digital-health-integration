## What it does

Adds the LIS SES sanitary laboratory integration: four profiles (sampling act ServiceRequest, Specimen, indicator result Observation, DiagnosticReport) whose subject is a sampling Location rather than a Patient, five new identifier systems with NamingSystems, and the terminology behind them. That terminology is a 3,027-code indicator CodeSystem, a 908-code national substance-name CodeSystem plus a 543-code SNOMED CT supplement, research type, department and report type code systems, and a compliance status to `Observation.interpretation` ConceptMap. It also adds a workflow page, intro and notes pages for each profile in en/ru/uz, and changelog entries.

Build: SUSHI 0 errors, 0 warnings. QA reports 12 errors. 10 of them are new and all come from the missing Substance example (see below). The other errors (screening risk, ICCC-3 version, `path-image-source`) were already there. The 63,608 warnings are almost all "script did not come from a trusted template", which the latest publisher raises on every page. None of the warnings is on a PR artifact. All SNOMED CT codes passed terminology validation. Note: this container ran out of memory during the Jekyll step, so it was run separately and the publisher was then pointed at its output. Validation itself was not affected.

## Mechanical fixes applied

None.

## Feedback

- **Build errors from a Substance profile that does not exist yet.** `UZCoreSubstance` is not in `uz.dhp.core` 0.14.0. `Observation.focus` is commented out in the profile and in the residual-chlorine example, but `example-sanitary-lab-result-nitrates` still sets `focus = Reference(Substance/example-sanitary-substance-drinking-water)`, so the reference cannot be resolved (QA errors). Several places also still describe `focus` and link to `uz-core-substance` and to `Substance-example-sanitary-substance-drinking-water.html`, which are broken links: `sanitary-laboratory.md` (diagram and "Recording the indicator results"), the Result Observation intro and notes (including the JSON sample), and the changelog in en/ru/uz. Either merge after the core Substance PR, or remove `focus` everywhere until then.
- **`lab-rep-152` minted in a new integrations code system.** `SanitaryLabReportTypeCS` copies the numbering of UZ Core `lab-report-types-cs`, which ends at `lab-rep-151`. The next report type core adds will most likely also be `lab-rep-152`, with a different meaning, so the same code would exist in two systems. The air report belongs in core `lab-report-types-cs`. The same applies to the three `SanitaryLabDepartmentCS` departments, which are laboratory categories and could be added to core `lab-categories-cs` instead of a parallel system.
- **The accession number system is unique only within one laboratory.** The NamingSystem says the value is unique within the laboratory named in `assigner`, and the example value is `26`. Modelling guidelines §2.8 require a value to be unique across the platform within its system: if numbers are unique only per issuer, the system itself must be scoped to that laboratory, not disambiguated through `assigner`.
- **`Specimen.type` mixes sample material with sampling places.** `SubstanceNamesVS` holds SNOMED CT *(substance)* concepts plus national codes, and some of those codes are places: the examples use `sbnam-0031-00001` "Water supply network (consumer tap)", and the list also has "Clean water reservoir" and "Water standpipe". The place is already the Location in `subject`. Guidelines §5 also ask for SNOMED CT concepts from the hierarchy that fits the element, which for `Specimen.type` is *(specimen)*.

## Questions for the author

- Does lab-report-types-cs `lab-rep-133` ("Ob-havo omillarini o'lchash bo'yicha - sonli bayonnoma", the numerical report on measuring weather factors) cover the air examinations, or is the air sample report really a different report?
- Are LIS SES sample numbers (the QR codes) and act numbers unique across the whole republic, or only within one SES branch? If only within a branch, those systems need scoping per branch too.
- Is `sbnam-0031-*` (consumer tap, reservoir, standpipe) the sample type in LIS SES, or the sampling point? If it is the point, it belongs on the Location and the sample type would be drinking water.

## Screenshots

- `shot-1.png`: Sanitary Laboratory page overview, with the workflow table and the resource diagram (note the Substance node).
- `shot-2.png`: Sanitary Laboratory Result Observation differential, showing the categories, indicator binding, Location subject and `focus` left on the base resource.
- `shot-3.png`: Sanitary laboratory report types ValueSet, mixing core `lab-report-types-cs` codes with the new integrations `lab-rep-152`.
