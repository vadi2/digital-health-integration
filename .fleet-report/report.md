## What it does

The PR makes `https://dhp.uz/fhir/core/sid/doc/uz/medical-record-number` mean the hospitalization identifier (DMED `hospitalization.id`) instead of the printed inpatient card number. It does this in all inpatient forms (003, 027, 066, 066-1, 096, 097), in their examples and mapping pages, and in the NamingSystem description. Dispensary and registration EpisodeOfCare examples (dispensary condition, Form 027, Narcology, Psychiatry, Hepatitis) switch to the Core type `chr-0130-0001` (Dispensary observation). It also adds an optional `category[priority]` slice to Surgical procedure for marking an operation as main or concomitant, using HL7 v2-0418 codes with a ru/uz supplement.

## Earlier feedback

- Forms 066, 066-1, 096, 097 and the medical-record-number NamingSystem should describe the same identifier as 003/027: **addressed**. All examples now carry hospitalization ids, the mapping pages in all three languages describe the system the same way, and the NamingSystem description was rewritten. Two minor leftovers still contrast the medical case number with "inpatient record numbers": the medical-case-number NamingSystem description (`input/fsh/NamingSystems.fsh:100`) and the Form 027 medical case row (`input/pagecontent/form-027-mapping.md:62`).
- Narcology, psychiatry and hepatitis registration episodes should use `chr-0130-0001`: **addressed**. The examples and the three pages (en/ru/uz) are updated, and Narcology gains a Service type row.

## Mechanical fixes applied

None.

Build: SUSHI 0 errors, 0 warnings. IG Publisher QA has 9 errors and 425 warnings. None of the errors are in files this PR touches: they are the screening risk examples, the cancer ICCC-3 version, the `path-image-source` IG parameters and the Form 066 payment ConceptMap `covtp-0001-00015` target that is already on main. Jekyll was OOM-killed alongside the publisher in this container, so the QA run reused pages from an earlier Jekyll pass.

## Feedback

Ready for approving and merging.

## Questions for the author

- The Cancer EpisodeOfCare example (`input/fsh/profiles/CancerEpisodeOfCare.fsh:47`) still uses `mserv-0001-00004` (Treatment services). Is the cancer registry episode a treatment episode, or a dispensary registration like narcology, psychiatry and hepatitis, in which case it should also move to `chr-0130-0001`?

![NamingSystem description](shot-1.png)
shot-1.png: the medical-record-number NamingSystem now defines the system as the hospitalization identifier.

![Changelog](shot-2.png)
shot-2.png: changelog entries for procedure priority and the hospitalization identifier.

![Narcology episode table](shot-3.png)
shot-3.png: the Narcology registration episode now documents the Service type `chr-0130-0001`.
