Instance: example-ambulance-call-location
InstanceOf: UZCoreLocation
Usage: #example
Title: "Example Location - Ambulance Call Address"
Description: "Patient's home address to which the ambulance team was called"
* language = #uz
* status = #active
* mode = #instance
* name = "Bemorning uyi"
* address.text = "Toshkent shahar, Yunusobod tumani, Amir Temur ko'chasi 108"

Instance: example-ambulance-call-encounter
InstanceOf: AmbulanceEncounter
Usage: #example
Title: "Example Ambulance Encounter - Hypertensive Crisis Call"
Description: "Ambulance call to a patient at home with a significant change in blood pressure; the patient was taken to hospital"
* language = #uz
* identifier[callCardNumber].value = "01.CM5742/26"
* status = #completed
* class[dhpClass] = $v3-ActCode#EMER "Tez yordam (03)"
* priority = $v3ActPriority#EM "Favqulodda vaziyat"
* type[nationalType] = $encounter-type-ambulance-cs#emer5-0006-1 "Birlamchi"
* subject = Reference(Patient/example-salim)
* subjectStatus = $encounter-subject-status-cs#gencl-0003-00002 "Hushsiz"
* serviceProvider = Reference(Organization/example-ambulance-station)

* participant[0].type = $v3-ParticipationType#ATND "kuzatib boruvchi shifokor"
* participant[=].actor = Reference(PractitionerRole/example-ambulance-physician-role)

* reason[0].use = $encounter-reason-use-ambulance-cs#emer103054 "Qon bosimining sezilarli darajada o'zgarishi"
* reason[=].value[0].concept = $icd-10#I10 "Essential (primary) hypertension"

* actualPeriod.start = "2026-03-01T09:30:00+05:00"
* actualPeriod.end = "2026-03-01T10:15:00+05:00"

* diagnosis[0].condition[0].concept = $icd-10#I10 "Essential (primary) hypertension"

* admission.admitSource = $sct#257630004 "House"
* admission.destination = Reference(Location/example-location)
* admission.dischargeDisposition = $discharge-disposition-home-cs#mserv-0004-00001 "Kasalxonaga yotqizildi"

* location[0].location = Reference(Location/example-ambulance-call-location)
* location[=].period.start = "2026-03-01T09:42:00+05:00"
* location[=].period.end = "2026-03-01T10:05:00+05:00"

Instance: example-ambulance-station
InstanceOf: UZCoreOrganization
Usage: #example
Title: "Example Organization - Ambulance Station"
Description: "Emergency medical service station whose team answered the call"
* language = #uz
* identifier[taxId].value = "201103103"
* active = true
* type.coding[organizationalStructure] = $organizational-structure-cs#211 "Tez tibbiy yordam stansiyasi"
* name = "Toshkent shahar tez tibbiy yordam stansiyasi"

Instance: example-ambulance-physician
InstanceOf: UZCorePractitioner
Usage: #example
Title: "Example Practitioner - Ambulance Physician"
Description: "Physician of the ambulance team that answered the call"
* language = #uz
* active = true
* name.use = #official
* name.text = "Rustamov Jasur Akmalovich"
* name.family = "Rustamov"
* name.given = "Jasur"

Instance: example-ambulance-physician-role
InstanceOf: UZCorePractitionerRole
Usage: #example
Title: "Example PractitionerRole - Ambulance Physician"
Description: "Emergency physician role at the ambulance station"
* language = #uz
* active = true
* practitioner = Reference(Practitioner/example-ambulance-physician)
* organization = Reference(Organization/example-ambulance-station)
* code.coding[role] = $position-and-profession-cs#2212.105 "Tez tibbiy yordam vrachi"
