ValueSet: DMEDOrdersServiceRequestBasisVS
Id: dmed-orders-service-request-basis-vs
Title: "DMED ServiceRequest basis"
Description: "Treatment basis codes DMED can send for a ServiceRequest."
* insert IntegrationsValueSet(dmed-orders-service-request-basis-vs)
* ^experimental = true
* ^status = #draft

* include codes from system dmed-orders-service-request-basis-cs
