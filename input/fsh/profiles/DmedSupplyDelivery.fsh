Profile: DMEDSupplyDelivery
Parent: UZCoreSupplyDelivery
Id: dmed-supplydelivery
Title: "DMED SupplyDelivery Profile"
Description: "Integration profile for physical transfer of goods between warehouses and returns in DMED."
* ^status = #active
* ^experimental = true
* ^publisher = "DHP Integration"


* identifier[delivery] ^short = "Unique identifier of the transfer or return document"
* identifier[delivery].value 1..1
* identifier[delivery].value ^short = "DMED transactions.uuid"

* suppliedItem
  * itemReference only Reference(UZCoreInventoryItem)
  * itemReference ^short = "Reference to SOURCE warehouse InventoryItem lot (Traceability)"
  * quantity from UnitOfPackageVS (extensible)
  * quantity.value ^short = "Delivered quantity in package units"

* occurrenceDateTime ^short = "Timestamp of physical receipt confirmation"

* destination ^short = "Receiving warehouse or clinic"

* supplier only Reference(UZCoreOrganization)
* supplier ^short = "Clinic that owns the source warehouse"

* receiver only Reference(UZCoreOrganization)
* receiver ^short = "Clinic that owns the receiving warehouse"

* suppliedItem.extension contains
    SupplyDeliveryReturnReason named returnReason 0..1 MS

Instance: example-dmed-supplydelivery-transfer
InstanceOf: DMEDSupplyDelivery
Title: "Example DMED SupplyDelivery - Transfer"
Description: "Example physical supply delivery fulfillment for requested medication."
Usage: #example

* status = #completed

* identifier[delivery].value = "019a4b75-6e10-7bd0-96da-b49b87531024"

* basedOn[0] = Reference(example-dmed-supplyrequest-line1)

* suppliedItem[0]
  * itemReference = Reference(InventoryItem/example-dmed-inventoryitem-lot)
  * quantity = UnitOfPrimaryPackageCS#pac-0001-00002 "Ampoule"
  * quantity.value = 40

* occurrenceDateTime = "2026-10-28T14:30:00Z"

* extension[deliverFrom].valueReference = Reference(Location/example-location-1)

* destination = Reference(Location/example-location-2)

* supplier = Reference(Organization/example-organization)

* receiver = Reference(Organization/example-organization)

Instance: example-dmed-supplydelivery-return
InstanceOf: DMEDSupplyDelivery
Title: "Example DMED SupplyDelivery - Return"
Description: "Example return of damaged ampoules from the receiving warehouse back to the source warehouse, with the return reason on the supplied item."
Usage: #example

* status = #completed

* identifier[delivery].value = "019a4b80-2c41-7d10-8e3a-3f6b1c2d9a51"

* suppliedItem[0]
  * itemReference = Reference(InventoryItem/example-dmed-inventoryitem-lot)
  * quantity = UnitOfPrimaryPackageCS#pac-0001-00002 "Ampoule"
  * quantity.value = 5
  * extension[returnReason].valueString = "Damaged ampoules found on receipt"

* occurrenceDateTime = "2026-10-29T10:00:00Z"

* extension[deliverFrom].valueReference = Reference(Location/example-location-2)

* destination = Reference(Location/example-location-1)

* supplier = Reference(Organization/example-organization)

* receiver = Reference(Organization/example-organization)
