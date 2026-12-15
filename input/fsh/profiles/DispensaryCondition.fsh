Profile: DispensaryCondition
Parent: UZCoreCondition
Id: dispensary-condition
Title: "Dispensary Condition"
Description: "Diagnosis for which a patient is placed under dispensary observation, with the course of the disease or whether it was detected for the first time in the patient's life or in the current year."
* ^status = #draft
* ^experimental = true

* extension contains
    $condition-disease-course named diseaseCourse 0..1 MS and
    DispensaryDiseaseEpisodicity named episodicity 0..1 MS
* extension[diseaseCourse] ^short = "Course of the disease: acute or subacute"
* extension[diseaseCourse].value[x] only CodeableConcept
* extension[diseaseCourse].valueCodeableConcept from DispensaryDiseaseCourseVS (required)
* extension[episodicity] ^short = "Detected for the first time in the patient's life or in the current year"
