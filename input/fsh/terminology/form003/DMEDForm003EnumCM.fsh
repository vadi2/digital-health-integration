// Blood group and Rh factor use dmed-form-111-blood-group-cm and dmed-form-111-rhesus-factor-cm.

Instance: dmed-form-003-transporting-method-cm
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED Form 003 transporting_method mapping"
Description: "Maps DMED `transporting_method` to `patient-transport-mobility-cs`."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-form-003-transporting-method-cm"
* name = "DMEDForm003TransportingMethodCM"
* status = #draft
* experimental = false
* publisher = "Uzinfocom"
* group[+].source = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/dmed-form-003-transporting-method-cs"
* group[=].target = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/patient-transport-mobility-cs"
* group[=].element[+].code = #"can_move_independently"
* group[=].element[=].display = "может самостоятельно передвигаться"
* group[=].element[=].target[+].code = #"chr-0033-0003"
* group[=].element[=].target[=].display = "Yura oladi"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"in_wheelchair"
* group[=].element[=].display = "в коляске"
* group[=].element[=].target[+].code = #"chr-0033-0001"
* group[=].element[=].target[=].display = "Nogironlar aravachasida"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"on_stretcher"
* group[=].element[=].display = "на носилках"
* group[=].element[=].target[+].code = #"chr-0033-0002"
* group[=].element[=].target[=].display = "Zambilda"
* group[=].element[=].target[=].relationship = #equivalent

Instance: dmed-form-003-result-treatment-discharge-disposition-cm
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED Form 003 result_treatment to discharge disposition"
Description: "Maps DMED `result_treatment` to `Encounter.admission.dischargeDisposition`."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-form-003-result-treatment-discharge-disposition-cm"
* name = "DMEDForm003ResultTreatmentDischargeDispositionCM"
* status = #draft
* experimental = false
* publisher = "Uzinfocom"
* group[+].source = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/dmed-form-003-result-treatment-cs"
* group[=].target = "https://terminology.dhp.uz/fhir/core/CodeSystem/encounter-discharge-disposition-home-cs"
* group[=].element[+].code = #"discharged"
* group[=].element[=].display = "Выписан"
* group[=].element[=].target[+].code = #"mserv-0004-00004"
* group[=].element[=].target[=].display = "Chiqarildi"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"healthy"
* group[=].element[=].display = "Выписан из больницы: здоров"
* group[=].element[=].target[+].code = #"mserv-0004-00004"
* group[=].element[=].target[=].display = "Chiqarildi"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #"no_change"
* group[=].element[=].display = "Выписан из больницы: без изменений"
* group[=].element[=].target[+].code = #"mserv-0004-00004"
* group[=].element[=].target[=].display = "Chiqarildi"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #"slight_improvement"
* group[=].element[=].display = "Выписан из больницы: незначительное улучшение"
* group[=].element[=].target[+].code = #"mserv-0004-00004"
* group[=].element[=].target[=].display = "Chiqarildi"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #"discharged_at_his_own_request"
* group[=].element[=].display = "Выписан по собственному желанию"
* group[=].element[=].target[+].code = #"mserv-0004-00003"
* group[=].element[=].target[=].display = "O'zi chiqib ketdi"
* group[=].element[=].target[=].relationship = #equivalent
* group[+].source = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/dmed-form-003-result-treatment-cs"
* group[=].target = "http://terminology.hl7.org/CodeSystem/discharge-disposition"
* group[=].element[+].code = #"transferred_to_another_facility"
* group[=].element[=].display = "Переведен в другое медицинское учреждение"
* group[=].element[=].target[+].code = #"other-hcf"
* group[=].element[=].target[=].display = "Other healthcare facility"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"deceased"
* group[=].element[=].display = "Скончался"
* group[=].element[=].target[+].code = #"exp"
* group[=].element[=].target[=].display = "Expired"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"deceased_after_28_weeks"
* group[=].element[=].display = "Скончалась после 28й недели беременности"
* group[=].element[=].target[+].code = #"exp"
* group[=].element[=].target[=].display = "Expired"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #"deceased_after_childbirth"
* group[=].element[=].display = "Скончалась после родов"
* group[=].element[=].target[+].code = #"exp"
* group[=].element[=].target[=].display = "Expired"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #"deceased_before_28_weeks"
* group[=].element[=].display = "Скончалась до 28й недели беременности"
* group[=].element[=].target[+].code = #"exp"
* group[=].element[=].target[=].display = "Expired"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #"deceased_before_childbirth"
* group[=].element[=].display = "Скончалась до родов"
* group[=].element[=].target[+].code = #"exp"
* group[=].element[=].target[=].display = "Expired"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #"deceased_in_er"
* group[=].element[=].display = "Скончался(ась) в приемном покое"
* group[=].element[=].target[+].code = #"exp"
* group[=].element[=].target[=].display = "Expired"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target

Instance: dmed-form-003-result-treatment-death-cm
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED Form 003 result_treatment to death circumstance"
Description: "Maps DMED `result_treatment` deaths to the value of the `death-context` Observation: a local death context code, or SNOMED CT antepartum or postpartum maternal death. Death is recorded only in the document: the Patient is not updated and carries no `deceased[x]`."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-form-003-result-treatment-death-cm"
* name = "DMEDForm003ResultTreatmentDeathCM"
* status = #draft
* experimental = false
* publisher = "Uzinfocom"
* group[+].source = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/dmed-form-003-result-treatment-cs"
* group[=].target = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/death-context-cs"
* group[=].element[+].code = #"deceased_in_er"
* group[=].element[=].display = "Скончался(ась) в приемном покое"
* group[=].element[=].target[+].code = #"chr-0030-0001"
* group[=].element[=].target[=].display = "Qabulxonada vafot etgan"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"deceased_before_28_weeks"
* group[=].element[=].display = "Скончалась до 28й недели беременности"
* group[=].element[=].target[+].code = #"chr-0030-0002"
* group[=].element[=].target[=].display = "Homiladorlikning 28-haftasigacha vafot etgan"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"deceased_after_28_weeks"
* group[=].element[=].display = "Скончалась после 28й недели беременности"
* group[=].element[=].target[+].code = #"chr-0030-0003"
* group[=].element[=].target[=].display = "Homiladorlikning 28-haftasidan keyin vafot etgan"
* group[=].element[=].target[=].relationship = #equivalent
* group[+].source = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/dmed-form-003-result-treatment-cs"
* group[=].target = "http://snomed.info/sct"
* group[=].element[+].code = #"deceased_before_childbirth"
* group[=].element[=].display = "Скончалась до родов"
* group[=].element[=].target[+].code = #"31868001"
* group[=].element[=].target[=].display = "Antepartum maternal death"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"deceased_after_childbirth"
* group[=].element[=].display = "Скончалась после родов"
* group[=].element[=].target[+].code = #"5866003"
* group[=].element[=].target[=].display = "Postpartum maternal death"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"deceased"
* group[=].element[=].display = "Скончался"
* group[=].element[=].noMap = true

Instance: dmed-form-003-hospitalization-reason-cm
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED Form 003 hospitalization reason mapping"
Description: "Maps DMED `hospitalization_reason` to the SNOMED CT value of the Form 003 \"Reason for hospital admission\" Observation."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-form-003-hospitalization-reason-cm"
* name = "DMEDForm003HospitalizationReasonCM"
* status = #draft
* experimental = false
* publisher = "Uzinfocom"
* group[+].source = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/dmed-form-003-hospitalization-reason-cs"
* group[=].target = "http://snomed.info/sct"
* group[=].element[+].code = #"disease"
* group[=].element[=].display = "Kasallik"
* group[=].element[=].target[+].code = #64572001
* group[=].element[=].target[=].display = "Disease"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"injury"
* group[=].element[=].display = "Jarohat"
* group[=].element[=].target[+].code = #417746004
* group[=].element[=].target[=].display = "Traumatic injury"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"car_accident"
* group[=].element[=].display = "Yo'l-transport hodisasi"
* group[=].element[=].target[+].code = #214031005
* group[=].element[=].target[=].display = "Motor vehicle traffic accident"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"planned"
* group[=].element[=].display = "Rejali gospitalizatsiya"
* group[=].element[=].target[+].code = #103390000
* group[=].element[=].target[=].display = "Elective"
* group[=].element[=].target[=].relationship = #equivalent

Instance: dmed-form-003-working-capacity-cm
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED Form 003 working_capacity mapping"
Description: "Maps DMED `working_capacity` to `work-capacity-status-cs`."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-form-003-working-capacity-cm"
* name = "DMEDForm003WorkingCapacityCM"
* status = #draft
* experimental = false
* publisher = "Uzinfocom"
* group[+].source = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/dmed-form-003-working-capacity-cs"
* group[=].target = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/work-capacity-status-cs"
* group[=].element[+].code = #"recovered"
* group[=].element[=].display = "Восстановилась"
* group[=].element[=].target[+].code = #"chr-0036-0001"
* group[=].element[=].target[=].display = "To'liq tiklangan"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"reduced"
* group[=].element[=].display = "Снизилась"
* group[=].element[=].target[+].code = #"chr-0036-0002"
* group[=].element[=].target[=].display = "Pasaygan"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"temporarily_disabled"
* group[=].element[=].display = "Временно нетрудоспособен"
* group[=].element[=].target[+].code = #"chr-0036-0003"
* group[=].element[=].target[=].display = "Vaqtincha yo'qolgan"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"fully_disabled_due_to_illness"
* group[=].element[=].display = "Полностью нетрудоспособен в результате заболевания"
* group[=].element[=].target[+].code = #"chr-0036-0004"
* group[=].element[=].target[=].display = "Mazkur kasallik sababli butunlay yo'qolgan"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"disabled_for_other_reasons"
* group[=].element[=].display = "Нетрудоспособен по другим причинам"
* group[=].element[=].target[+].code = #"chr-0036-0005"
* group[=].element[=].target[=].display = "Boshqa sabablarga ko'ra yo'qolgan"
* group[=].element[=].target[=].relationship = #equivalent

Instance: dmed-form-003-analyses-cm
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED Form 003 analyses mapping"
Description: "Maps DMED `analyses[].title` to the admission screening Observation code."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-form-003-analyses-cm"
* name = "DMEDForm003AnalysesCM"
* status = #draft
* experimental = false
* publisher = "Uzinfocom"
* targetScopeCanonical = Canonical(DMEDForm003AnalysisMappingTargetVS)
* group[+].source = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/dmed-form-003-analyses-cs"
* group[=].target = "http://loinc.org"
// A legacy combined label does not identify two independently measured results.
* group[=].element[+].code = #"blood"
* group[=].element[=].display = "Крови (KW, СПИД и другие)"
* group[=].element[=].noMap = true
* group[=].element[+].code = #"rw-1"
* group[=].element[=].display = "RW I"
* group[=].element[=].target[+].code = #"22461-8"
* group[=].element[=].target[=].display = "Reagin Ab [Presence] in Serum"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #"rw-2"
* group[=].element[=].display = "RW II"
* group[=].element[=].target[+].code = #"22461-8"
* group[=].element[=].target[=].display = "Reagin Ab [Presence] in Serum"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #"hiv"
* group[=].element[=].display = "ВИЧ 1"
* group[=].element[=].target[+].code = #"56888-1"
* group[=].element[=].target[=].display = "HIV 1+2 Ab+HIV1 p24 Ag [Presence] in Serum or Plasma by Immunoassay"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #"hiv_II"
* group[=].element[=].display = "ВИЧ 2"
* group[=].element[=].target[+].code = #"56888-1"
* group[=].element[=].target[=].display = "HIV 1+2 Ab+HIV1 p24 Ag [Presence] in Serum or Plasma by Immunoassay"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #"hiv_express"
* group[=].element[=].display = "ВИЧ экспресс"
* group[=].element[=].target[+].code = #"80387-4"
* group[=].element[=].target[=].display = "HIV 1+2 Ab [Presence] in Serum, Plasma or Blood by Rapid immunoassay"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"cbc"
* group[=].element[=].display = "Общий анализ крови"
* group[=].element[=].target[+].code = #"58410-2"
* group[=].element[=].target[=].display = "CBC panel - Blood by Automated count"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"hemoglobin"
* group[=].element[=].display = "Гемоглобин"
* group[=].element[=].target[+].code = #"718-7"
* group[=].element[=].target[=].display = "Hemoglobin [Mass/volume] in Blood"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"hbsAg-1"
* group[=].element[=].display = "Гепатит Б"
* group[=].element[=].target[+].code = #"5196-1"
* group[=].element[=].target[=].display = "Hepatitis B virus surface Ag [Presence] in Serum or Plasma by Immunoassay"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"hcv"
* group[=].element[=].display = "Гепатит С"
* group[=].element[=].target[+].code = #"13955-0"
* group[=].element[=].target[=].display = "Hepatitis C virus Ab [Presence] in Serum or Plasma by Immunoassay"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[+].code = #"toxoplasmosis"
* group[=].element[=].display = "Токсоплазмоз"
* group[=].element[=].target[+].code = #"22577-1"
* group[=].element[=].target[=].display = "Toxoplasma gondii Ab [Presence] in Serum"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[+].code = #"general-urine-analysis"
* group[=].element[=].display = "Общий анализ мочи"
* group[=].element[=].target[+].code = #"24356-8"
* group[=].element[=].target[=].display = "Urinalysis complete panel - Urine"
* group[=].element[=].target[=].relationship = #equivalent
// No LOINC coprology panel; 10704-5 covers only ova and parasites.
* group[=].element[+].code = #"stool-analysis"
* group[=].element[=].display = "Анализ кала"
* group[=].element[=].noMap = true
// The title names neither specimen nor analyte.
* group[=].element[+].code = #"smear-analysis"
* group[=].element[=].display = "Анализ мазка"
* group[=].element[=].noMap = true
// The title names no antibody.
* group[=].element[+].code = #"antibody-titer"
* group[=].element[=].display = "Титр антител"
* group[=].element[=].noMap = true
// The title names no analyte.
* group[=].element[+].code = #"pcr-test"
* group[=].element[=].display = "ПЦР тест"
* group[=].element[=].noMap = true
* group[=].element[+].code = #"stool-culture"
* group[=].element[=].display = "Бакпосев кала"
* group[=].element[=].target[+].code = #"625-4"
* group[=].element[=].target[=].display = "Bacteria identified in Stool by Culture"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"feces_back_seeding"
* group[=].element[=].display = "Бакпосев кала"
* group[=].element[=].target[+].code = #"625-4"
* group[=].element[=].target[=].display = "Bacteria identified in Stool by Culture"
* group[=].element[=].target[=].relationship = #equivalent
* group[+].source = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/dmed-form-003-analyses-cs"
* group[=].target = "http://snomed.info/sct"
* group[=].element[+].code = #"pediculosis"
* group[=].element[=].display = "Педикулез"
* group[=].element[=].target[+].code = #20848007
* group[=].element[=].target[=].display = "Infestation caused by Pediculus"
* group[=].element[=].target[=].relationship = #equivalent
* group[+].source = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/dmed-form-003-analyses-cs"
* group[=].target = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/form-003-observation-code-cs"
* group[=].element[+].code = #"abstract_disease"
* group[=].element[=].display = "Абстрактные болезни"
* group[=].element[=].target[+].code = #"other-diseases"
* group[=].element[=].target[=].display = "Mavhum kasalliklar"
* group[=].element[=].target[=].relationship = #equivalent
* group[+].source = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/dmed-form-003-analyses-cs"
* group[=].target = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/form111-analysis-test-code-cs"
* group[=].element[+].code = #"gonococcus"
* group[=].element[=].display = "Гонококк"
* group[=].element[=].target[+].code = #"chr-0001-00001"
* group[=].element[=].target[=].display = "Gonokokk"
* group[=].element[=].target[=].relationship = #equivalent
