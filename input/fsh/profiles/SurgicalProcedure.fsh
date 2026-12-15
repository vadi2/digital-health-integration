Profile: SurgicalProcedure
Parent: UZCoreProcedure
Id: form-066-surgical-procedure
Title: "Surgical procedure"
Description: "An operation recorded in the surgical procedures section of a form, coded with an ICHI stem code narrowed to the codes DMED carries. The id and canonical URL still name form 066, where the profile was first used, and are kept for backwards compatibility."
* ^experimental = true
* ^status = #active
* ^date = "2026-09-28"
* ^publisher = "Uzinfocom"

* category ^slicing.discriminator.type = #value
* category ^slicing.discriminator.path = "$this"
* category ^slicing.rules = #open
* category ^slicing.description = "Whether the operation is the main or a concomitant one; other category codes are allowed alongside it"
* category ^slicing.ordered = false
* category contains priority 0..1 MS
* category[priority] from ProcedurePriorityVS (required)
* category[priority] ^short = "Main (1) or concomitant (2) operation"

* code 1..1 MS
// Admits the withdrawn codes DMED still holds, so records already in DMED stay valid.
// Use the core $ichi-vs for anything the platform codes itself.
* code from $dmed-ichi-vs (required)
* occurrence[x] 1..1 MS
* occurrenceDateTime only dateTime
* performer 1..* MS
