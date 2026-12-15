Instance: sanitary-lab-compliance-status-to-interpretation
InstanceOf: ConceptMap
Usage: #definition
Title: "Sanitary Laboratory Compliance Status to Observation Interpretation"
Description: "Maps the LIS SES compliance status of an indicator result to `Observation.component.interpretation`, with the journal norm as the reference range or expected outcome. UNKNOWN and NOT_APPLICABLE have no target: the Observation is sent without an interpretation. Use IND only for a qualitative outcome that the test could not classify."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/sanitary-lab-compliance-status-to-interpretation"
* name = "SanitaryLabComplianceStatusToInterpretation"
* status = #draft
* experimental = false
* publisher = "Uzinfocom"

* group[+].source = Canonical(SanitaryLabComplianceStatusCS)
* group[=].target = $v3-ObservationInterpretation
* targetScopeCanonical = "https://terminology.dhp.uz/fhir/core/ValueSet/observation-interpretation-vs"

* group[=].element[+].code = #COMPLIANT
* group[=].element[=].display = "Me'yorga mos"
* group[=].element[=].target[+].code = #N
* group[=].element[=].target[=].display = "Normal"
* group[=].element[=].target[=].relationship = #equivalent

* group[=].element[+].code = #BELOW
* group[=].element[=].display = "Me'yordan past"
* group[=].element[=].target[+].code = #L
* group[=].element[=].target[=].display = "Low"
* group[=].element[=].target[=].relationship = #equivalent

* group[=].element[+].code = #ABOVE
* group[=].element[=].display = "Me'yordan yuqori"
* group[=].element[=].target[+].code = #H
* group[=].element[=].target[=].display = "High"
* group[=].element[=].target[=].relationship = #equivalent

* group[=].element[+].code = #NON_COMPLIANT
* group[=].element[=].display = "Me'yorga mos emas"
* group[=].element[=].target[+].code = #A
* group[=].element[=].target[=].display = "Abnormal"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[=].target[=].comment = "The source code covers qualitative deviations from an expected norm; Abnormal also covers quantitative deviations."

* group[=].element[+].code = #UNCERTAIN
* group[=].element[=].display = "Shartli moslik"
* group[=].element[=].target[+].code = #IND
* group[=].element[=].target[=].display = "Indeterminate"
* group[=].element[=].target[=].relationship = #related-to
* group[=].element[=].target[=].comment = "Use only when the test cannot classify an outcome as positive or negative, or as detected or not detected."

* group[=].element[+].code = #UNKNOWN
* group[=].element[=].display = "Noma'lum"
* group[=].element[=].noMap = true

* group[=].element[+].code = #NOT_APPLICABLE
* group[=].element[=].display = "Qo'llanilmaydi"
* group[=].element[=].noMap = true
