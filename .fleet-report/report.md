## What it does

Adds a `JihozMedDevice` profile (on UZ Core Device). It carries medical equipment cards from the JihozMed system into the DHP Supplies component. It also adds a local 673-code, three-level medical equipment classification bound to `Device.type`, and two NamingSystems for the JihozMed and UzASBO inventory numbers. Ten Device extensions cover the photo, country of origin and manufacturer country, installation and warranty dates, contract, invoice, price in UZS and card creation date. A `funding-source` extension takes codes from a new local `FundingSourceCS` plus core's `financing-source-cs`. There is one example, a video colonoscope.

Build: SUSHI 0 errors / 0 warnings. The IG Publisher (latest) reports 7 errors and 15198 warnings. None of them come from the PR's artifacts: the errors are root-folder scripts, `path-image-source` and screening `screening-risk-match`. Almost all the warnings are the publisher's untrusted `questionnaire-links.js` script warning, repeated on every page.

## Mechanical fixes applied

- `FundingSourceExtension` now declares its contexts with the `Context:` keyword instead of hand-written `^context[n]` rules (modelling guidelines §2.5). The generated StructureDefinition is unchanged.
- I tried removing "ValueSet" from the two ValueSet titles and then reverted it. Without the suffix, each ValueSet has the same title as its CodeSystem, and the publisher treats duplicate titles as an error.

## Feedback

- **Funding source duplicates core.** UZ Core already has `financing-source-cs` / `financing-source-vs` and a `medicationadministration-funding-source` extension for the same idea: the funding line a stock was bought from. This PR adds a second local `FundingSourceCS` whose codes overlap core's. For example, "Markazlashtirilgan xarid" overlaps core's "Markazlashtirilgan byudjet", and "Xalqaro moliya instituti krediti" overlaps core's "Kredit". It also adds a second extension, bound `required` where core's is `extensible`. Its description and a code comment say it was copied from the DMED Sklad (`dmedprofiles`) work. The missing codes belong in core's `financing-source-cs`, and the extension should be one shared core extension whose context covers Device, InventoryItem and SupplyRequest. Otherwise two integrations will send funding sources from two different code systems.
- **`Device.type` binding replaces the national SNOMED CT binding and blocks other codings.** UZ Core binds `Device.type` (0..*) `preferred` to SNOMED CT devices (`<<49062001`). This profile puts a `required` binding to the local classification on the whole repeating element. That forbids a second coding, such as SNOMED CT `469849008` "Flexible video colonoscope" for the example, and the modelling guidelines (§4, repeating-element bindings) say not to do this. Put the local classification on an open slice of `type` (required there is fine) so SNOMED CT and other codes can still sit alongside it.
- **The example's timeline doesn't add up.** The colonoscope was made on 2018-01-01, installed on 2018-05-10 and its warranty ended on 2023-01-01. Yet its purchase contract (`CN-UZMED-2024-889`) and invoice (`INV-OLY-2024-001`, which also suggests Olympus while the manufacturer is UAB VILTECHMEDA) are numbered 2024. Make the contract and invoice predate installation, or move the dates, so implementers copy one consistent story.

![JihozMed Device key elements: extensions, identifier slices and the required type binding](shot-1.png)
*shot-1.png: Key elements of the new profile.*

![Rendered colonoscope example](shot-2.png)
*shot-2.png: The example. The contract and invoice are numbered 2024 for a device installed in 2018.*

![Medical equipment classification CodeSystem](shot-3.png)
*shot-3.png: The new 673-code classification. Some level-3 displays, such as "Ko'chma" and "Portativ", only make sense together with their parent.*

## Questions for the author

- Are JihozMed inventory numbers (and UzASBO's) unique across the whole country, or only within one organization? If they are only unique per organization, the identifier system has to be scoped to the issuer (modelling guidelines §2.8). Also, these systems use the core `sid/prd/uz/device/...` path: has core agreed to that, and should the NamingSystems live in core?
- Is the classification "of 28.02.2025" an official Ministry of Health document that will be maintained, and who owns it? Several level-3 displays mean nothing on their own: "Portativ" appears 3 times, "Boshqa asboblar" 6 times, and "Defibrillyatorlar" is both a level-2 and a level-3 code. In `Device.type` the coding then reads just "Portable". Can the displays be made self-describing, for example "Portable ultrasound device"?
- Is there a reason to model the contract and invoice as extensions holding a number and a file, rather than referencing FHIR `Contract`, `Invoice` or `DocumentReference` resources? Does the Supplies component ever need more than the number?
