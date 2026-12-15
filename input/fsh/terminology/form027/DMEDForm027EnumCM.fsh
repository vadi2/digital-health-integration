// ConceptMaps from DMED Form 027 tokens (dmed-form-027-*-cs) to the codes the
// Form 027 document sends.

Instance: dmed-form-027-hospitalization-purpose-cm
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED Form 027 purpose mapping"
Description: "Maps DMED hospitalization referral `purpose[]` to core `encounter-type-cs` for diagnostics, consultation and treatment and to `hospitalization-purpose-cs` for the rest, sent in ServiceRequest.reason.concept of the Form 027 hospitalization request. Each DMED value becomes its own reason. DMED has no token for \"other\": when other_purpose_checked is set, send `hospitalization-purpose-cs#other` with the other_purpose text in reason.concept.text."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-form-027-hospitalization-purpose-cm"
* name = "DMEDForm027HospitalizationPurposeCM"
* status = #draft
* experimental = false
* publisher = "Uzinfocom"
* group[+].source = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/dmed-form-027-hospitalization-purpose-cs"
* group[=].target = "https://terminology.dhp.uz/fhir/core/CodeSystem/encounter-type-cs"
* group[=].element[+].code = #"diagnostic"
* group[=].element[=].display = "Диагностика"
* group[=].element[=].target[+].code = #"mserv-0001-00002"
* group[=].element[=].target[=].display = "Diagnostika"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"consultation"
* group[=].element[=].display = "Консультация"
* group[=].element[=].target[+].code = #"mserv-0001-00003"
* group[=].element[=].target[=].display = "Konsultativ"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"treatment"
* group[=].element[=].display = "Лечение"
* group[=].element[=].target[+].code = #"mserv-0001-00004"
* group[=].element[=].target[=].display = "Davolash"
* group[=].element[=].target[=].relationship = #equivalent
* group[+].source = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/dmed-form-027-hospitalization-purpose-cs"
* group[=].target = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/hospitalization-purpose-cs"
* group[=].element[+].code = #"inspection"
* group[=].element[=].display = "Осмотр"
* group[=].element[=].target[+].code = #"examination"
* group[=].element[=].target[=].display = "Ko'rik"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"dispensary_control"
* group[=].element[=].display = "Д-контроль"
* group[=].element[=].target[+].code = #"dispensary-control"
* group[=].element[=].target[=].display = "D-nazorat"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"childbirth"
* group[=].element[=].display = "Родоразрешение"
* group[=].element[=].target[+].code = #"delivery"
* group[=].element[=].target[=].display = "Tug'ruq"
* group[=].element[=].target[=].relationship = #equivalent

Instance: dmed-form-027-hospitalization-type-cm
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED Form 027 hospitalization_type mapping"
Description: "Maps DMED `hospitalization_type` (Bemor turi, Form 027 item 2: the setting of the treatment the patient is referred for) to the value of the `hospitalization-referral-order-parameter-cs#treatment-setting` order detail of the Form 027 hospitalization request. It is not Encounter.class: Encounter.class is the class of the DMED medical case the referral is written in (`AMB`, or `IMP` when `is_inpatient_patient` is true)."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-form-027-hospitalization-type-cm"
* name = "DMEDForm027HospitalizationTypeCM"
* status = #draft
* experimental = false
* publisher = "Uzinfocom"
* group[+].source = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/dmed-form-027-hospitalization-type-cs"
* group[=].target = "http://terminology.hl7.org/CodeSystem/v3-ActCode"
* group[=].element[+].code = #"ambulatory"
* group[=].element[=].display = "Амбулаторное лечение"
* group[=].element[=].target[+].code = #AMB
* group[=].element[=].target[=].display = "ambulatory"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"hospitalTreatment"
* group[=].element[=].display = "Стационарное лечение"
* group[=].element[=].target[+].code = #IMP
* group[=].element[=].target[=].display = "inpatient encounter"
* group[=].element[=].target[=].relationship = #equivalent

Instance: dmed-form-027-diagnosis-type-cm
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED Form 027 diagnosis type mapping"
Description: "Maps the DMED diagnosis type to `diagnosis-role-integration`, sent in Condition.category and used as the code of the matching sub-section of the Form 027 referral and diagnosis section."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-form-027-diagnosis-type-cm"
* name = "DMEDForm027DiagnosisTypeCM"
* status = #draft
* experimental = false
* publisher = "Uzinfocom"
* group[+].source = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/dmed-form-027-diagnosis-type-cs"
* group[=].target = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/diagnosis-role-integration"
* group[=].element[+].code = #"main"
* group[=].element[=].display = "Основной"
* group[=].element[=].target[+].code = #"main"
* group[=].element[=].target[=].display = "Asosiy tashxis"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"additional"
* group[=].element[=].display = "Сопутствующий"
* group[=].element[=].target[+].code = #"concomitant"
* group[=].element[=].target[=].display = "Yondosh tashxis"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"background"
* group[=].element[=].display = "Фоновый"
* group[=].element[=].target[+].code = #"background"
* group[=].element[=].target[=].display = "Fon tashxis"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"critical"
* group[=].element[=].display = "Осложнение"
* group[=].element[=].target[+].code = #"complication"
* group[=].element[=].target[=].display = "Asorat"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #"competing"
* group[=].element[=].display = "Конкурирующий"
* group[=].element[=].target[+].code = #"competing"
* group[=].element[=].target[=].display = "Raqobat tashxis"
* group[=].element[=].target[=].relationship = #equivalent

Instance: dmed-form-027-hospitalization-status-cm
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED Form 027 hospitalization status mapping"
Description: "Maps the DMED hospitalization `status` to ServiceRequest.status of the Form 027 hospitalization request. Until the patient is admitted and while the stay runs the request is `active`; once the stay has ended (completed, or the patient was transferred) it is `completed`; a rejected, cancelled or refused referral is `revoked`, with the DMED `reject_reason` in ServiceRequest.note."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-form-027-hospitalization-status-cm"
* name = "DMEDForm027HospitalizationStatusCM"
* status = #draft
* experimental = false
* publisher = "Uzinfocom"
* group[+].source = "https://terminology.dhp.uz/fhir/integrations/CodeSystem/dmed-form-027-hospitalization-status-cs"
* group[=].target = "http://hl7.org/fhir/request-status"
* group[=].element[+].code = #"created"
* group[=].element[=].display = "Создано"
* group[=].element[=].target[+].code = #active
* group[=].element[=].target[=].display = "Active"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #"approved"
* group[=].element[=].display = "Одобрено"
* group[=].element[=].target[+].code = #active
* group[=].element[=].target[=].display = "Active"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #"confirmed"
* group[=].element[=].display = "Подтверждено"
* group[=].element[=].target[+].code = #active
* group[=].element[=].target[=].display = "Active"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #"in_progress"
* group[=].element[=].display = "В процессе"
* group[=].element[=].target[+].code = #active
* group[=].element[=].target[=].display = "Active"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #"completed"
* group[=].element[=].display = "Завершено"
* group[=].element[=].target[+].code = #completed
* group[=].element[=].target[=].display = "Completed"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #"provided"
* group[=].element[=].display = "Завершено"
* group[=].element[=].target[+].code = #completed
* group[=].element[=].target[=].display = "Completed"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #"transfered"
* group[=].element[=].display = "Переведен"
* group[=].element[=].target[+].code = #completed
* group[=].element[=].target[=].display = "Completed"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #"rejected"
* group[=].element[=].display = "Отменено"
* group[=].element[=].target[+].code = #revoked
* group[=].element[=].target[=].display = "Revoked"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #"canceled"
* group[=].element[=].display = "Отменен"
* group[=].element[=].target[+].code = #revoked
* group[=].element[=].target[=].display = "Revoked"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #"refused"
* group[=].element[=].display = "Отказано"
* group[=].element[=].target[+].code = #revoked
* group[=].element[=].target[=].display = "Revoked"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
