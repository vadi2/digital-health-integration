## What it does

Adds four LIS SES sanitary laboratory profiles (ServiceRequest for the sampling act, Specimen, a result Observation with each indicator as a component, DiagnosticReport), with their code systems, value sets, a compliance status ConceptMap, five NamingSystems, examples and a Sanitary Laboratory page in en/ru/uz. The terminology includes 3,027 local indicator codes and 908 national substance-name codes.

## Blocking for the author

- `Specimen.type` is bound to `substance-names-vs`. That value set holds SNOMED CT substance concepts, such as 11713004 "Water", and national codes, some of which are sampling places rather than materials, such as `sbnam-0031-00001` "Suv ta'minoti tarmog'i (iste'molchi krani)" (consumer tap), used in both examples. SNOMED CT has specimen concepts for this element: 119318008 "Water specimen", 446302006 "Air specimen", 119320006 "Food specimen".
- New local codes duplicate codes that already exist:
  - `sanitary-sampling-act-template-cs` repeats core `lab-report-types-cs` `lab-rep-116` "Suv namunasini olish dalolatnomasi" (water sampling act) and `lab-rep-117` "Oziq-ovkat mahsulotlaridan namunalar olish bo'yicha dalolatnoma" (food sampling act).
  - `sanitary-lab-report-type-cs` mints `lab-rep-152` "Havo namunalarini tekshirish bo'yicha sonli bayonnoma" (air report) outside core, so it will collide with core's next `lab-rep-152`.
  - `sanitary-lab-indicator-cs` has duplicates: `sanind-0001-00001` "Nitrat" and `sanind-0001-00070` "Nitratlar"; `sanind-0001-00069` and `sanind-0001-02960` "Qo'rg'oshin" (lead); `sanind-0001-00427` and `sanind-0001-00428` "Elektr bo'yicha tashkil etuvchisi, kV/m". There is no record of a LOINC or SNOMED CT search for the indicators.
- Identifiers are not modelled per guidelines §2.8. None of the four profiles slices `identifier` (or `Specimen.accessionIdentifier`) with a fixed `system`, as `BloodServiceRequest` does. The accession number NamingSystem says values are unique only within one laboratory (example value `26`), so the system should be scoped to that laboratory rather than left to `assigner`.

## Mechanical fixes

- 7be0a1b: merged upstream main. The conflicts were additive: aliases, NamingSystems and the sushi-config page list.
- dc1f69b: moved the PR's changelog entries (en/ru/uz) into a new *In development* section. Main released 0.15.0, so they had merged into the released section.
- e86dddf: removed the `Observation.focus` / UZ Core Substance text, diagram node and links from the Sanitary Laboratory page, the Observation notes and the changelogs (en/ru/uz). The profile and example have that part commented out, and UZ Core 0.14.0 has no Substance profile. The page linked to the non-existent `Substance-example-sanitary-substance-drinking-water.html`, which is the likely cause of the IG Publisher CI failure. Not verified: the CI log was not reachable from this session and no publisher run was allowed.
- 61cacc7: the ConceptMap description now names `Observation.component.interpretation` instead of `Observation.interpretation`.

## Other findings

- `sanitary-research-type-cs` is a second SNOMED CT supplement. It translates 11713004 "Water", 15158005 "Air", 415555003 "Soil" and 255620007 "Food" identically to `substance-names-snomed-cs`. One supplement and a value set over it would avoid two competing designations.
- `substance-names-vs` contains 11 SNOMED CT national-extension concepts, not International ones. Examples: 444051000124101 "Energy drink" (US), 999486921000087103 "Dragon fruit" (Canada), 901000161107 "Cocoa". The other 532 SNOMED CT codes are active in the International edition.
- The rejected specimen example uses status `unavailable` (lost, destroyed or consumed). R5 `unsatisfactory` fits a sample in a non-sterile container better.
- `Observation.value[x]` is reserved for a PHR-manager "alert level" with no type or binding. `component.value[x]` excludes CodeableConcept, although the ConceptMap covers qualitative detected / not detected outcomes.
- `ServiceRequest.performer` lists the laboratory and the technician. In R5, several performers are alternatives, not a team.
- No example references the `example-sanitary-sampling-point` Location: all of them send `subject.display` only.
