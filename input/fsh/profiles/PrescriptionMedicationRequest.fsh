Invariant: prescription-mr-1
Description: "A reimbursement prescription has a clinical reason or diagnosis"
Severity: #error
Expression: "category.coding.where(system = 'https://terminology.dhp.uz/fhir/core/CodeSystem/medication-request-order-type-cs' and code = 'rembr-0001-00001').exists() implies reason.exists()"

Invariant: prescription-mr-2
Description: "Each dosage instruction has a route, or a method when DMED gives a method rather than a route"
Severity: #error
Expression: "dosageInstruction.all(route.exists() or method.exists())"

Profile: PrescriptionMedicationRequest
Parent: UZCoreMedicationRequest
Id: prescription-medicationrequest
Title: "Prescription MedicationRequest"
Description: "Electronic prescription created in DMED."
* ^status = #draft
* ^experimental = true
* insert PrescriptionMetaSource
* obeys prescription-mr-1 and prescription-mr-2

* identifier 1..* MS
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains dmedPrescription 1..1 MS and dmedPrescriptionUUID 0..1 MS
* identifier[dmedPrescription].use 1..1 MS
* identifier[dmedPrescription].use = #official
* identifier[dmedPrescription].type 1..1 MS
* identifier[dmedPrescription].type = http://terminology.hl7.org/CodeSystem/v2-0203#PLAC
* identifier[dmedPrescription].system 1..1 MS
* identifier[dmedPrescription].system = $dmed-prescription-id
* identifier[dmedPrescription].value 1..1 MS
* identifier[dmedPrescriptionUUID].use 1..1 MS
* identifier[dmedPrescriptionUUID].use = #secondary
* identifier[dmedPrescriptionUUID].system 1..1 MS
* identifier[dmedPrescriptionUUID].system = $dmed-prescription-uuid
* identifier[dmedPrescriptionUUID].value 1..1 MS

* status MS
* statusReason MS
* statusChanged MS
* intent = #order
* category 1..* MS
* category ^slicing.discriminator.type = #value
* category ^slicing.discriminator.path = "$this"
* category ^slicing.rules = #open
* category ^slicing.ordered = false
* category contains outpatient 1..1 MS and reimbursement 0..1 MS
* category[outpatient] = $medicationrequest-admin-location#outpatient
* category[outpatient] ^short = "Always outpatient"
* category[reimbursement] = $medication-request-order-type-cs#rembr-0001-00001
* category[reimbursement] ^short = "Present on a reimbursement prescription"
* medication only CodeableReference(PrescriptionMedication)
* subject MS
* encounter MS
* encounter ^comment = "The appointment Encounter the prescription was written in, when DHP has it. Not sent otherwise."
* authoredOn 1..1 MS
* requester 1..1 MS
* reason MS
* insurance MS
* insurance ^comment = "Prescription is the sole writer of this request. It adds the ClaimResponse reference asynchronously after Reimbursement has processed the existing request; it does not wait for ClaimResponse before creating the request."
* extension[trustee] 0..1 MS

* effectiveDosePeriod 1..1 MS
* effectiveDosePeriod.start 1..1 MS
* effectiveDosePeriod.end 1..1 MS
* dosageInstruction 1..* MS
* dosageInstruction.patientInstruction MS
* dosageInstruction.timing 1..1 MS
* dosageInstruction.timing.repeat 1..1 MS
* dosageInstruction.timing.repeat.frequency 1..1 MS
* dosageInstruction.timing.repeat.period 1..1 MS
* dosageInstruction.timing.repeat.periodUnit 1..1 MS
* dosageInstruction.timing.repeat.boundsDuration MS
* dosageInstruction.route MS
* dosageInstruction.route ^comment = "The route that the DMED prescription route to FHIR route ConceptMap gives for the DMED route. Left out when the DMED route names a method rather than a route; the DMED code is then in `method`."
* dosageInstruction.method MS
* dosageInstruction.method ^comment = "The DMED route code from DMEDPrescriptionRouteCS when it names a method rather than a route, such as Инстилляция or Капельно."
* dosageInstruction.doseAndRate 1..* MS
* dosageInstruction.doseAndRate.doseQuantity 1..1 MS
* dosageInstruction.doseAndRate.doseQuantity.value 1..1 MS
* dosageInstruction.doseAndRate.doseQuantity.unit 1..1 MS
* dosageInstruction.doseAndRate.doseQuantity.system 1..1 MS
* dosageInstruction.doseAndRate.doseQuantity.code 1..1 MS

* dispenseRequest 1..1 MS
* dispenseRequest.quantity 1..1 MS
* dispenseRequest.quantity.value 1..1 MS
* dispenseRequest.quantity.unit 1..1 MS
* dispenseRequest.quantity.system 1..1 MS
* dispenseRequest.quantity.code 1..1 MS
* dispenseRequest.expectedSupplyDuration 1..1 MS
* dispenseRequest.expectedSupplyDuration ^maxValueQuantity = 90 'd' "days"
* dispenseRequest.expectedSupplyDuration ^short = "At most 90 days"
* dispenseRequest.expectedSupplyDuration.value 1..1 MS
* dispenseRequest.expectedSupplyDuration.unit 1..1 MS
* dispenseRequest.expectedSupplyDuration.system 1..1 MS
* dispenseRequest.expectedSupplyDuration.system = "http://unitsofmeasure.org"
* dispenseRequest.expectedSupplyDuration.code 1..1 MS
* dispenseRequest.expectedSupplyDuration.code = #d
* dispenseRequest.validityPeriod 1..1 MS
* dispenseRequest.validityPeriod.start 1..1 MS
* dispenseRequest.validityPeriod.end 1..1 MS
