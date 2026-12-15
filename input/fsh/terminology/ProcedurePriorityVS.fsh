ValueSet: ProcedurePriorityVS
Id: procedure-priority-vs
Title: "Procedure priority"
Description: "Procedure priorities"
* insert IntegrationsValueSet(procedure-priority-vs)
* ^status = #draft
* ^experimental = true
* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(ProcedurePriorityCS)

* $v2-0418#1 "the primary procedure"
* $v2-0418#2 "for ranked secondary procedures"
