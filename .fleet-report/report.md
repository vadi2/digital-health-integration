# Triage: digital-health-integration PR 165 "Reset QA limits to 0"

Head reviewed: 26267be3fdab1dae07a0bb38e7ed628fb94796e6 (matches the given HEAD_OID). Bucket: **author**. No fixes made; the merge of main was aborted because its conflicts need content decisions.

## What it does
Sets the IG Publisher QA ceiling in CI to 0 errors / 0 warnings and clears QA issues to get there. It swaps local codes and SNOMED CT findings in Observation.code for SNOMED CT observables or LOINC, fixes ConceptMap relationships (adding `parent` links to the cancer registry dictionary), fixes the `ofType(boolean)` screening risk scoring and adds ignoreWarnings entries.

## Blocking for the author
1. Conflicts with main need content decisions, and 0/0 cannot pass yet. Main (30 commits ahead, incl. 0.15.0) remodelled the same rows. Form 003 onset-to-admission delay is "not transmitted" and its example was deleted. Form 066 delay is coded via the DMED urgency time ConceptMap to disease-injury-delay-cs, where the PR uses LOINC 77977-7 "Illness duration" with a Range. The Form 003 clinical course moved to a Composition section, where the PR uses SNOMED CT 278844005 "General clinical state". Form 096 discharge rows were rewritten. Main also raised the ceiling to 28 errors / 456 warnings, 6 of the errors from a core validator bug (hapifhir/org.hl7.fhir.core#2914) that ignoreWarnings cannot suppress. The ig-publisher check already fails on the PR head.
2. Invented `parent` links in CancerRegistryDictionaryICD10CS contradict their uz/ru displays. 7641 "Bilateral cleft hard palate" is under 7642 "Qattiq tanglay yorig'i bir tomonlama" (unilateral cleft hard palate). 1412 "Alpha heavy chain disease" is under 1413 "Gamma-og'ir zanjirlar kasalligi" (gamma heavy chain disease). 1390 "Mixed small and large cell (diffuse)" is under 1391 "Katta hujayrali (diffuz)" (large cell, diffuse). So the "parents" keep `equivalent` mappings even though they are narrower than their ICD-10 targets, e.g. 7642 to Q35.1 "Cleft hard palate". All 29 added parents need a clinical check.
3. Breaking changes to artifacts already released in 0.15.0 (most also in 0.14.0) are filed under `#### Changed`, with no `#### Breaking changes` entry or old-to-new table. cyanosis-distribution-vs drops chr-0094-0001 "Umumiy" and chr-0094-0002 "Og'iz atrofi". newborn-daily-observation-component-vs drops five SNOMED CT codes, including 106076001 "Skin finding" and 300471006 "Finding of frequency of urination". 772131003 "Umbilical cord stump separated" changes from dateTime to boolean. 240 cancer registry codes become unmapped. After the rebase, the entries also have to move out of the 0.15.0 section into a new In development section.

## Mechanical fixes
None.

## Other findings
- Supplement designations describe the form field, not the code. LOINC 11412-4 "Physical findings of Respiratory system Narrative" gets "Дыхательная недостаточность" / "Nafas yetishmovchiligi" (respiratory insufficiency). SNOMED CT 11429006 "Consultation" gets "Заключение терапевта" / "Terapevt xulosasi" (therapist's conclusion), and Form 003 uses 11429006 for another consultation.
- Plain procedures are now used in Observation.code: 3457005 "Patient referral" (Forms 066, 066-1), 11429006 "Consultation" and 73007006 "Dermatology consultation and report" (Form 111). These are domain choices to confirm.
- DHIS example `example-tb-microscopy` is described as sputum smear microscopy and the profile fixes method 278289002 "Microscopy technique". Its new code is 85748009 "BACTEC susceptibility test for slow growing Mycobacteria", a culture DST. DHISObservationCodeCM still maps Tub002-0008 to LOINC 89876-7 and Tub002-0010 to 30745-4 "XR Chest Views" as `equivalent`, the codes the PR drops from the examples.
- The new ignoreWarnings entries for "finding in Observation.code" cite hapifhir/org.hl7.fhir.core#2870, a publisher false positive, so they are acceptable.
- SUSHI: 0 errors before and after (no changes made). All new SNOMED CT codes are active (checked on tx.fhir.org).
