## What it does

Adds the DMED Prescription integration: five profiles (MedicationRequest, Medication, MedicationDispense, MedicationAdministration, Provenance), a mapping page in en/ru/uz with a resource diagram, profile intro/notes pages, eight NamingSystems and a full example story (prescription, signature, dispense, sale amount, administration and transaction Bundles). It also publishes DMED and Pharmaceutical Committee registry source code systems, with ConceptMaps to UZ Core INN, WHO ATC, UZ Core dose forms and SNOMED CT routes. The CI build gets a swap/memory-monitoring wrapper (`scripts/ci-publisher.sh`).

Build: SUSHI has 0 errors. The IG Publisher (3.0.11) ran with 13 errors and 425 warnings. That is within the CI ceiling of 28/446, but 4 of the errors come from this PR (see below). The run needed `-Xmx10g` plus swap here; at 6 GB the publisher ran out of heap while generating the combined package.

![Prescription page overview and resource diagram](shot-1.png)
*shot-1.png: Prescription page overview and resource diagram.*

## Mechanical fixes applied

None. Nothing the modelling guidelines prescribe unambiguously needed changing.

## Feedback

- **MedicationAdministration route and method contradict each other.** `dosage.route` is 1..1. But the [DMED administration method](ConceptMap-dmed-administration-method-to-fhir-route.html) ConceptMap leaves `combined` and `endoneural` unmapped and says "only the DMED code is sent", so a valid resource cannot be built for those methods. The mapped SNOMED CT routes are also put in `dosage.method` (bound to SNOMED administration *method* codes), not in `dosage.route`. Either put the mapped route in `route` and relax it to 0..1 with a route-or-method invariant, as `prescription-mr-2` does on MedicationRequest, or say where `route` comes from for these two codes. (shot-2.png)
- **Product identifiers on MedicationDispense.** `identifier[globalTradeItemID]` and `identifier[markingID]` on PrescriptionMedicationDispense reuse the Asl Belgisi GTIN and marking systems that UZCoreMedication already slices. `MedicationDispense.identifier` identifies the dispense event, and the profile's own `^short` says "not a dispense key". The product and package identifiers belong on the dispensed (batch) Medication, for example a contained Medication per dispense if the package codes are specific to it. (shot-3.png)
- **QA errors introduced by the PR.** Four errors on [dmed-prescription-route-to-fhir-route](ConceptMap-dmed-prescription-route-to-fhir-route.html) and [dmed-administration-method-to-fhir-route](ConceptMap-dmed-administration-method-to-fhir-route.html): "The target code 'pharm-0001-0052' is not valid in the value set …/CodeSystem/route-codes-cs|0.14.0". The code does exist in core `route-codes-cs`, so this may be a validator quirk like the documented `dmed-form-003-analyses-cm` case. Either fix it or record it as a known baseline error with a reason.
- **Missing Uzbek (and partly English) designations.** The new original DMED code systems do not follow the guideline that original code systems default to Uzbek with ru/en translations:
  - `dmed-prescription-route-cs`, `dmed-prescription-dose-form-cs` and `dmed-administration-method-cs` are Russian only.
  - `dmed-prescription-type-cs` is English only.
  - `dmed-prescription-status-cs` is en+ru.
  - The intake timing, frequency period and cancellation reason code systems are ru+en.
  
  These displays are what ConceptMap pages and implementers show to users.

![Administration dosage: route 1..1, method bound to SNOMED method codes](shot-2.png)
*shot-2.png: PrescriptionMedicationAdministration `dosage.route` is 1..1 while `method` is bound to SNOMED CT administration method codes.*

![Dispense identifier slices for GTIN and marking codes](shot-3.png)
*shot-3.png: PrescriptionMedicationDispense slices product GTIN and package marking codes into the dispense's own identifiers.*

## Questions for the author

- Does a DMED treatment course item always carry an administration method, and is a separate route ever recorded? That decides whether `dosage.route` can stay 1..1.
- Are the Asl Belgisi package marking codes reported per dispense line, or per batch? If per dispense, would a contained Medication per dispense work for you instead of `MedicationDispense.identifier`?
- The DMED INN, dose form and route lists contain many codes with the same meaning (around 1,470 exact-message "both mapped as equivalent" suppressions were added to `ignoreWarnings.txt`). Are these real duplicates in DMED that will stay, or could DMED retire them so the suppression list doesn't have to be regenerated whenever the maps change?
