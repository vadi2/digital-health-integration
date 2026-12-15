# Triage: uzinfocom-org/digital-health-integration PR 214 (Dmedwarehouse profiles)

Bucket: **author**. Head before: 5ead94a. SUSHI 0 errors before and after. Merged main (0.15.0).

## What it does
Adds DMED Sklad warehouse integration profiles (InventoryItem, InventoryReport, SupplyRequest, SupplyDelivery, Medication), with two extensions, an inventory report NamingSystem, DMED dose form and package unit CodeSystems, a dose form ConceptMap and ignoreWarnings entries for it.

## Blocking for the author
- The dose form CodeSystem, ValueSet and ConceptMap duplicate the released `dmed-prescription-dose-form-*` artifacts (same 372 codes). The two maps disagree on 36 codes, e.g. DMED #1 'Aэрозоль для ингаляций' maps to AER102 'ingalyatsiya uchun dozalangan aerozol' in one and AER101 'aerozol' in the other.
- 532 local package-unit codes (UnitOfPrimary/SecondaryPackageCS) replace core's SNOMED CT InventoryUnitVS on every quantity, e.g. pac-0001-00002 'Ampula' vs 732978007 'Ampule'. Map them to core instead.
- Medication strength is modelled in package units: the Diclofenac 75 mg/3 ml example reads as 75 Ampoule / 1 Ampoule. doseForm is rebound to local DMED codes instead of the national MedicationDoseFormVS.

## Mechanical fixes
- f1c0271 Merged upstream main (0.15.0); resolved changelog conflicts by keeping main and moving the DMED entry into a new In development section (en/ru/uz)
- d9c8069 Stripped CRLF line endings from the 40 added ignoreWarnings.txt lines
- ecb8ab6 Replaced the new $medical-product-classification alias with the existing $atc alias
- 0c6a3c9 Profile ids write the resource name as one word (dmed-inventoryitem, dmed-inventoryreport, dmed-supplydelivery, dmed-supplyrequest), changelog links updated
- 51c00ff Dropped 'Profile' and 'ValueSet' from the DMED profile and ValueSet titles

## Other findings
- FundingSourceExtension duplicates core MedicationAdministrationFundingSource (required here, extensible in core).
- The return reason is free text, and a return cannot be told apart from a transfer. Core InventoryOperationReasonVS has invrs-0001-00007 'Return in' and invrs-0001-00008 'Return to supplier'.
- The examples are incoherent: a Neomycin request is fulfilled with a Diclofenac lot, the 'Diclofenac' InventoryItem references Paracetamol, and one UUID is reused as three different identifiers.
- countType snapshot is not fixed. groupIdentifier is prefixed with 'DMED-' (guidelines 2.8). 'DMED' is in the profile ids. There are no intro/notes pages.
- The CodeSystems over 100 codes were not moved to manual-fsh, because they are expected to be dropped or reworked (see above).
