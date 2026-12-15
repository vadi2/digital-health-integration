CodeSystem: HospitalizationPurposeCS
Id: hospitalization-purpose-cs
Title: "Hospitalization purpose"
Description: "Purpose of a hospitalization referral (Gospitalizatsiya maqsadi): the multi-select checkbox group on the DMED hospitalization referral that Form 027 item 26 (Shifoxonaga yotqazish) refers to. Holds the purposes that core encounter-type-cs lacks; diagnostics, consultation and treatment use encounter-type-cs codes. Used in ServiceRequest.reason of the hospitalization request."
* insert OriginalCodeSystemDraft(hospitalization-purpose-cs)

* #examination "Ko'rik"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Осмотр"
  * ^designation[+].language = #en
  * ^designation[=].value = "Examination"

* #dispensary-control "D-nazorat"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Д-контроль"
  * ^designation[+].language = #en
  * ^designation[=].value = "Dispensary control"

* #delivery "Tug'ruq"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Родоразрешение"
  * ^designation[+].language = #en
  * ^designation[=].value = "Delivery"

* #other "Boshqa"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Другое"
  * ^designation[+].language = #en
  * ^designation[=].value = "Other"
