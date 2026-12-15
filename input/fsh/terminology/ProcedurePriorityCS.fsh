CodeSystem: ProcedurePriorityCS
Id: procedure-priority-cs
Title: "Procedure priority translations"
Description: "Procedure priority supplement with translations in Uzbek and Russian"
* insert SupplementCodeSystemDraft(procedure-priority-cs, $v2-0418, 3.0.0)

* #1
  * ^designation[0].language = #ru
  * ^designation[=].value = "Основное вмешательство"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Asosiy aralashuv"

* #2
  * ^designation[0].language = #ru
  * ^designation[=].value = "Сопутствующее вмешательство"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Yondosh aralashuv"
