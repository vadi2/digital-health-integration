Profile: PrescriptionProvenance
Parent: Provenance
Id: prescription-provenance
Title: "Prescription Provenance"
Description: "Signature of a prescription version. It derives from base Provenance because UZCoreProvenance does not yet allow MedicationRequest, MedicationDispense or MedicationAdministration as a target; it keeps the UZ Core activity binding."
* ^status = #draft
* ^experimental = true
* insert PrescriptionMetaSource

* target MS
* target only Reference(PrescriptionMedicationRequest or PrescriptionMedication or PrescriptionMedicationDispense or PrescriptionMedicationAdministration or UZCoreDeviceRequest or Bundle)
* occurredDateTime 1..1 MS
* recorded 1..1 MS
* activity 1..1 MS
* activity from $provenance-activity-types-vs (required)
* patient 1..1 MS
* patient only Reference(UZCorePatient)
* agent MS
* agent.type 1..1 MS
* agent.who MS
* agent.who only Reference(UZCorePractitionerRole)
* signature MS
* signature.type 1..* MS
* signature.when 1..1 MS
* signature.who 1..1 MS
* signature.who only Reference(UZCorePractitionerRole)
* signature.targetFormat 1..1 MS
* signature.sigFormat 1..1 MS
* signature.data 1..1 MS
