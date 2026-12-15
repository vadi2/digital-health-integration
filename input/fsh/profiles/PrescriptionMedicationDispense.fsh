Invariant: prescription-md-1
Description: "A completed dispense has the quantity, handover time and receiver"
Severity: #error
Expression: "status = 'completed' implies (quantity.exists() and whenHandedOver.exists() and receiver.exists())"

Invariant: prescription-md-2
Description: "A declined dispense has a reason and no handover"
Severity: #error
Expression: "status = 'declined' implies (notPerformedReason.exists() and whenHandedOver.empty())"

Profile: PrescriptionMedicationDispense
Parent: UZCoreMedicationDispense
Id: prescription-medicationdispense
Title: "Prescription MedicationDispense"
Description: "Medication actually supplied by a pharmacy against a DMED electronic prescription."
* ^status = #draft
* ^experimental = true
* insert PrescriptionMetaSource

* identifier 1..* MS
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains
    dmedDispense 1..1 MS and
    markingID 0..* MS
* identifier[dmedDispense].use 1..1 MS
* identifier[dmedDispense].use = #official
* identifier[dmedDispense].system 1..1 MS
* identifier[dmedDispense].system = $dmed-dispense-id
* identifier[dmedDispense].value 1..1 MS
* identifier[markingID]
  * ^short = "Marking code of a supplied package; not a dispense key"
  * ^definition = "Source-reported Asl Belgisi code of an individual supplied package. Repeat for each distinct code reported for this dispense. The same code may occur in an erroneous dispense and its replacement; it is not a globally unique dispense key."
  * system 1..1 MS
  * system = $markingID
  * value 1..1 MS
  * use 0..0
* status MS
* obeys prescription-md-1 and prescription-md-2
* category MS
* medication only CodeableReference(PrescriptionMedication)
* subject MS
* performer 1..* MS
* authorizingPrescription 1..1 MS
* authorizingPrescription only Reference(PrescriptionMedicationRequest)
* quantity MS
* quantity.value 1..1 MS
* quantity.unit 1..1 MS
* quantity.system 1..1 MS
* quantity.code 1..1 MS
* recorded 1..1 MS
* whenHandedOver MS
* receiver MS
