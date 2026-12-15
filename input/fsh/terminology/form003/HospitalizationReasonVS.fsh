ValueSet: HospitalizationReasonVS
Id: hospitalization-reason-vs
Title: "Hospitalization reason"
Description: "Reason for a hospital admission, sent as the value of the SNOMED CT 1269557005 \"Reason for hospital admission\" Observation in Form 003. DMED title-page values map here per the hospitalization reason ConceptMap."
* insert IntegrationsValueSet(hospitalization-reason-vs)
* ^status = #draft
* ^experimental = false
* include $sct#64572001 "Disease"
* include $sct#417746004 "Traumatic injury"
* include $sct#214031005 "Motor vehicle traffic accident"
* include $sct#103390000 "Elective"
