ValueSet: DMEDPrescriptionInnVS
Id: dmed-prescription-inn-vs
Title: "DMED prescription INN"
Description: "All DMED prescription INN codes."
* insert IntegrationsValueSet(dmed-prescription-inn-vs)
* ^status = #draft
* ^experimental = true
* include codes from system https://terminology.dhp.uz/fhir/integrations/CodeSystem/dmed-prescription-inn-cs

