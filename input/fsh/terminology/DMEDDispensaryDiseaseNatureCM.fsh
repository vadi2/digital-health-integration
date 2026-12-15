Instance: dmed-dispensary-disease-nature-to-dhp
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED Dispensary Disease Nature to DHP Dispensary Condition"
Description: "Maps DMED `disease_nature` values to the code a [Dispensary Condition](StructureDefinition-dispensary-condition.html) carries: acute and subacute go in the condition-diseaseCourse extension, first in life and first in the current year in the Dispensary Disease Episodicity extension, and `unspecified` sends neither."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-dispensary-disease-nature-to-dhp"
* name = "DMEDDispensaryDiseaseNatureToDHP"
* status = #draft
* experimental = true
* publisher = "Uzinfocom"
* sourceScopeCanonical = Canonical(DMEDDispensaryDiseaseNatureVS)

* group[+].source = Canonical(DMEDDispensaryDiseaseNatureCS)
* group[=].target = $sct

* group[=].element[+].code = #acute
* group[=].element[=].display = "O'tkir"
* group[=].element[=].target[+].code = #424124008
* group[=].element[=].target[=].display = "Sudden onset AND/OR short duration"
* group[=].element[=].target[=].relationship = #equivalent

* group[=].element[+].code = #subacute
* group[=].element[=].display = "Yarim o'tkir"
* group[=].element[=].target[+].code = #19939008
* group[=].element[=].target[=].display = "Subacute"
* group[=].element[=].target[=].relationship = #equivalent

* group[=].element[+].code = #life-firsttime
* group[=].element[=].display = "Hayotda birinchi marta aniqlangan"
* group[=].element[=].target[+].code = #255217005
* group[=].element[=].target[=].display = "First episode"
* group[=].element[=].target[=].relationship = #equivalent

// "Not stated" carries no meaning of its own, so neither extension is sent.
* group[=].element[+].code = #unspecified
* group[=].element[=].display = "Ko'rsatilmagan"
* group[=].element[=].noMap = true

* group[+].source = Canonical(DMEDDispensaryDiseaseNatureCS)
* group[=].target = Canonical(DispensaryDiseaseNatureCS)

* group[=].element[+].code = #year-firsttime
* group[=].element[=].display = "Joriy yilda birinchi marta aniqlangan"
* group[=].element[=].target[+].code = #chr-0128-0005
* group[=].element[=].target[=].display = "Joriy yilda birinchi marta aniqlangan"
* group[=].element[=].target[=].relationship = #equivalent
