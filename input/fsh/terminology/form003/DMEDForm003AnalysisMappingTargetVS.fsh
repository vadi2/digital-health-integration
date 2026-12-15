ValueSet: DMEDForm003AnalysisMappingTargetVS
Id: dmed-form-003-analysis-mapping-target-vs
Title: "DMED Form 003 analysis mapping targets"
Description: "Target codes used by the Form 003 analysis ConceptMap; source items without an established equivalent retain their source code."
* insert IntegrationsValueSet(dmed-form-003-analysis-mapping-target-vs)
* ^status = #draft
* ^experimental = false
* ^extension[+].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(Form096LoincSupplementCS)
* ^extension[+].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(Form111LoincSupplementCS)
* include $loinc#22461-8
* include $loinc#56888-1
* include $loinc#80387-4
* include $loinc#625-4
* include $loinc#58410-2
* include $loinc#718-7
* include $loinc#5196-1
* include $loinc#13955-0
* include $loinc#22577-1
* include $loinc#24356-8
* include $sct#20848007
* include Form003ObservationCodeCS#other-diseases
* include $form111-analysis-test-code-cs#chr-0001-00001
