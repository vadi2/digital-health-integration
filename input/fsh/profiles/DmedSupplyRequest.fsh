Profile: DMEDSupplyRequest
Parent: UZCoreSupplyRequest
Id: dmed-supplyrequest
Title: "DMED SupplyRequest Profile"
Description: "Integration profile for department requisition line items (1 resource per requested line) in DMED."
* ^status = #active
* ^experimental = true
* ^publisher = "DHP Integration"

* identifier[request] ^short = "Unique identifier of the requisition line"
* identifier[request].value 1..1
* identifier[request].value ^short = "DMED transaction_details.uuid"

* extension[groupIdentifier].valueIdentifier.value ^short = "\"DMED-\" + DMED transactions.document_number"

* requester only Reference(UZCorePractitioner)

* deliverFrom only Reference(UZCoreLocation or UZCoreOrganization)
* deliverFrom ^short = "Source warehouse or clinic"

* deliverTo only Reference(UZCoreLocation or UZCoreOrganization)
* deliverTo ^short = "Requesting warehouse or clinic"

* item only CodeableReference(UZCoreMedication)
* item ^short = "Requested medication"

* quantity from UnitOfPackageVS (extensible)
* quantity.value ^short = "Requested quantity in package units"

* extension contains
    FundingSourceExtension named fundingSource 0..1 MS

Instance: example-dmed-supplyrequest-line1
InstanceOf: DMEDSupplyRequest
Title: "Example DMED SupplyRequest - Line Item 1"
Description: "Example department supply requisition line item for medication."
Usage: #example

* status = #active

* identifier[request].value = "019a4b75-6e10-7bd0-96da-b49b87531024"
* extension[groupIdentifier].valueIdentifier.value = "DMED-REQ-2026-00412"

* authoredOn = "2026-10-28T09:15:00Z"

* requester = Reference(Practitioner/example-practitioner)

* deliverFrom = Reference(Location/example-location-1)

* deliverTo = Reference(Location/example-location-2)

* item.reference = Reference(Medication/example-neomycin-atc-medication)

* quantity = UnitOfPrimaryPackageCS#pac-0001-00002 "Ampoule"
* quantity.value = 50

* extension[fundingSource].valueCodeableConcept = $financing-source-cs#fnncl-0001-00004 "Budget"
