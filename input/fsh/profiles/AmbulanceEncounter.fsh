Profile: AmbulanceEncounter
Parent: UZCoreEncounter
Id: ambulance-encounter
Title: "Ambulance Encounter"
Description: "Encounter profile for an emergency medical service (ambulance) call, during which emergency medical care is provided to the patient"

* ^experimental = true
* ^status = #draft
* ^date = "2026-11-25"

* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "Identifiers of the ambulance call"
* identifier contains callCardNumber 1..1 MS
* identifier[callCardNumber] ^short = "Call card number in the ambulance MIS"
* identifier[callCardNumber].system 1..1 MS
* identifier[callCardNumber].system = $ambulance-call-card-number
* identifier[callCardNumber].value 1..1 MS

* subject 1..1

* basedOn only Reference(UZCoreMedicationRequest or UZCoreServiceRequest)

* partOf only Reference(UZCoreEncounter)

* serviceProvider 1..1
* serviceProvider only Reference(UZCoreOrganization)
* serviceProvider ^short = "Responsible emergency medical service organization"

* participant.actor 1..1
* participant.actor only Reference(UZCorePatient or UZCoreRelatedPerson or UZCorePractitioner or UZCorePractitionerRole or UZCoreHealthcareService)
* participant.actor ^short = "Person or service participating in the encounter"

* reason.use ^short = "Reason for the ambulance call"
* reason.value only CodeableReference(UZCoreCondition or UZCoreDiagnosticReport or UZCoreProcedure or UZCoreObservation)

* actualPeriod 1..1

* admission.destination only Reference(UZCoreLocation or UZCoreOrganization)
* admission.destination ^short = "Location or organization the patient is taken to after emergency care"
* admission.dischargeDisposition 1..1

* location 1..1
* location ^short = "Place the team was called to"
* location.period MS
