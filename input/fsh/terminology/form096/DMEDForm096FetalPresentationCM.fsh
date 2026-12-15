Instance: dmed-form-096-fetal-presentation-cm
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED Form 096 fetal presentation mapping"
Description: "Maps DMED Form 096 fetal presentation codes to SNOMED CT presentation and lie codes."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-form-096-fetal-presentation-cm"
* name = "DMEDForm096FetalPresentationCM"
* status = #draft
* experimental = false
* publisher = "Uzinfocom"
* group[0].source = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/dmed-form-096-fetal-presentation-cs"
* group[0].target = "http://snomed.info/sct"

// Retain the existing mapping targets without asserting clinical equivalence.
* group[0].element[+].code = #cephalic
* group[0].element[=].target[0].code = #1209182005
* group[0].element[=].target[0].relationship = #related-to
* group[0].element[+].code = #anterior_cephalic
* group[0].element[=].target[0].code = #1209182005
* group[0].element[=].target[0].relationship = #related-to
* group[0].element[+].code = #occipital
* group[0].element[=].target[0].code = #70028003
* group[0].element[=].target[0].relationship = #related-to
* group[0].element[+].code = #facial
* group[0].element[=].target[0].code = #21882006
* group[0].element[=].target[0].relationship = #related-to
* group[0].element[+].code = #frontal
* group[0].element[=].target[0].code = #8014007
* group[0].element[=].target[0].relationship = #related-to
* group[0].element[+].code = #breech
* group[0].element[=].target[0].code = #6096002
* group[0].element[=].target[0].relationship = #related-to
* group[0].element[+].code = #mixed
* group[0].element[=].target[0].code = #49168004
* group[0].element[=].target[0].relationship = #related-to
* group[0].element[+].code = #complete
* group[0].element[=].target[0].code = #49168004
* group[0].element[=].target[0].relationship = #related-to
* group[0].element[+].code = #incomplete
* group[0].element[=].target[0].code = #38049006
* group[0].element[=].target[0].relationship = #related-to
* group[0].element[+].code = #knee
* group[0].element[=].target[0].code = #249098007
* group[0].element[=].target[0].relationship = #related-to
* group[0].element[+].code = #full_leg
* group[0].element[=].target[0].code = #249097002
* group[0].element[=].target[0].relationship = #related-to
* group[0].element[+].code = #not_defined
* group[0].element[=].target[0].code = #871479001
* group[0].element[=].target[0].relationship = #related-to
* group[0].element[+].code = #transverse
* group[0].element[=].target[0].code = #73161006
* group[0].element[=].target[0].relationship = #related-to
