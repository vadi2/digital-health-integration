ValueSet: HospitalizationPurposeVS
Id: hospitalization-purpose-vs
Title: "Hospitalization purpose"
Description: "Purposes of a hospitalization referral, sent in ServiceRequest.reason of the hospitalization request referenced from the Form 027 next steps section. Diagnostics, consultation and treatment come from core encounter-type-cs and the other purposes from hospitalization-purpose-cs. A referral may carry several purposes; for `other` the free text goes in reason.concept.text."
* insert IntegrationsValueSet(hospitalization-purpose-vs)
* ^status = #draft
* ^experimental = true
* include $encounter-type-cs#mserv-0001-00002
* include $encounter-type-cs#mserv-0001-00003
* include $encounter-type-cs#mserv-0001-00004
* include codes from system hospitalization-purpose-cs
