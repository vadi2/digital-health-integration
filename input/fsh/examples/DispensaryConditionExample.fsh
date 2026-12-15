Instance: example-dispensary-condition
InstanceOf: DispensaryCondition
Title: "Example Dispensary Condition - Acute Myocardial Infarction"
Description: "Acute myocardial infarction recorded for Salim when he was placed under dispensary observation. DMED sent `disease_nature` = `acute`, which goes in the condition-diseaseCourse extension as SNOMED CT."
Usage: #example

* language = #uz
* extension[diseaseCourse].valueCodeableConcept = $sct#424124008 "Sudden onset AND/OR short duration"
* clinicalStatus = $condition-clinical#active "Active"
* verificationStatus = $condition-ver-status#confirmed "Confirmed"
* code = $icd-10#I21.9 "Acute myocardial infarction, unspecified"
* subject = Reference(example-salim)
* recordedDate = "2026-06-17"

Instance: example-dispensary-condition-first-this-year
InstanceOf: DispensaryCondition
Title: "Example Dispensary Condition - Hypertension First Detected This Year"
Description: "Hypertension recorded for Salim when DMED sent `disease_nature` = `year-firsttime`. SNOMED CT has no concept for the current year, so the Dispensary Disease Episodicity extension carries the local code."
Usage: #example

* language = #uz
* extension[episodicity].valueCodeableConcept = dispensary-disease-nature-cs#chr-0128-0005 "Joriy yilda birinchi marta aniqlangan"
* clinicalStatus = $condition-clinical#active "Active"
* verificationStatus = $condition-ver-status#confirmed "Confirmed"
* code = $icd-10#I10 "Essential (primary) hypertension"
* subject = Reference(example-salim)
* recordedDate = "2026-09-02"

Instance: example-dispensary-episode-of-care
InstanceOf: UZCoreEpisodeOfCare
Title: "Example UZ Core EpisodeOfCare - Dispensary Registration"
Description: "Salim's active dispensary observation after acute myocardial infarction, opened by DMED on the registration date. The diagnosis role is always `final`, because a patient is placed under dispensary observation only for an established diagnosis."
Usage: #example

* language = #uz
* status = #active
* type[serviceType] = $episode-of-care-type#chr-0130-0001 "Dispanser kuzatuvi"
* diagnosis[0].condition = Reference(Condition/example-dispensary-condition)
* diagnosis[0].use = $encounter-diagnosis-use-cs#final "Final"
* patient = Reference(example-salim)
* managingOrganization = Reference(example-organization)
* period.start = "2026-06-17"
* careManager = Reference(example-practitionerrole)
