ValueSet: DispensaryDiseaseCourseVS
Id: dispensary-disease-course-vs
Title: "Dispensary disease course"
Description: "Courses of a disease for which a patient is placed under dispensary observation, sent in the [condition-diseaseCourse](https://hl7.org/fhir/extensions/StructureDefinition-condition-diseaseCourse.html) extension."
* insert IntegrationsValueSet(dispensary-disease-course-vs)
* ^experimental = true

* include $sct#424124008 "Sudden onset AND/OR short duration"
* include $sct#19939008 "Subacute"
