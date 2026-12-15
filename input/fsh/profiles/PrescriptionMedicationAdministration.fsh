Invariant: prescription-ma-1
Description: "The dosage has a route, or a method when the administration method has no route"
Severity: #error
Expression: "dosage.route.exists() or dosage.method.exists()"

Profile: PrescriptionMedicationAdministration
Parent: UZCoreMedicationAdministration
Id: prescription-medicationadministration
Title: "Prescription MedicationAdministration"
Description: "Medication administration performed by healthcare personnel in a DMED treatment course. Self-administration at home is outside this profile."
* ^status = #draft
* ^experimental = true
* insert PrescriptionMetaSource
* obeys prescription-ma-1

* identifier 1..* MS
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains
    dmedAdministration 1..1 MS and
    treatmentCourse 1..1 MS and
    treatmentCourseOrder 1..1 MS
* identifier[dmedAdministration].use 1..1 MS
* identifier[dmedAdministration].use = #official
* identifier[dmedAdministration].system 1..1 MS
* identifier[dmedAdministration].system = $dmed-administration-id
* identifier[dmedAdministration].value 1..1 MS
* identifier[treatmentCourse].system 1..1 MS
* identifier[treatmentCourse].system = $dmed-treatment-course-id
* identifier[treatmentCourse].value 1..1 MS
* identifier[treatmentCourseOrder].system 1..1 MS
* identifier[treatmentCourseOrder].system = $dmed-treatment-course-order-id
* identifier[treatmentCourseOrder].value 1..1 MS
* status MS
* statusReason MS
* medication only CodeableReference(PrescriptionMedication)
* subject only Reference(UZCorePatient)
* basedOn 0..1 MS
* basedOn only Reference(UZCoreCarePlan)
* basedOn ^comment = "The DMED treatment course, when DHP has its CarePlan. DHP has a CarePlan only for courses created at an outpatient appointment; the course and course order ids are always sent in identifier."
* encounter MS
* encounter ^comment = "The appointment Encounter the treatment course was created in, when DHP has it. Not sent for courses without an appointment."
* occurence[x] only dateTime
* occurenceDateTime MS
* recorded 1..1 MS
* performer 1..* MS
* performer.actor only CodeableReference(UZCorePractitionerRole)
* request 0..0
* dosage 1..1 MS
* dosage.text MS
* dosage.route MS
* dosage.route ^comment = "The route that the DMED administration method to FHIR route ConceptMap gives for the DMED administration method. Left out for `combined` and `endoneural`, which have no route; the DMED code in `method` is then the only coding."
* dosage.method MS
* dosage.method ^comment = "The DMED administration method code from DMEDAdministrationMethodCS."
* dosage.dose 1..1 MS
* dosage.dose.value 1..1 MS
* dosage.dose.unit 1..1 MS
* dosage.dose.system 1..1 MS
* dosage.dose.code 1..1 MS
