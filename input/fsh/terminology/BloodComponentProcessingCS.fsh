CodeSystem: BloodComponentProcessingCS
Id: blood-component-processing-cs
Title: "Blood Service Operations"
Description: "Local codes representing blood service operations, including blood component processing, blood product quality control and referral of plasma for fractionation, where suitable standard terminology codes are unavailable."
* insert OriginalCodeSystemDraft(blood-component-processing-cs)

* #bcproc-0001-00002 "Nurlantirish"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Облучение"
  * ^designation[+].language = #en
  * ^designation[=].value = "Irradiation"

* #bcproc-0001-00004 "Qon mahsulotining sifat nazorati"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Контроль качества продукта крови"
  * ^designation[+].language = #en
  * ^designation[=].value = "Blood product quality control"

* #bcproc-0001-00005 "Fraksiyalashga yo‘naltirish"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Направление на фракционирование"
  * ^designation[+].language = #en
  * ^designation[=].value = "Plasma fractionation"
