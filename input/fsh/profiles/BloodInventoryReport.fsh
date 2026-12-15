Profile: BloodInventoryReport
Parent: UZCoreInventoryReport
Id: blood-inventoryreport
Title: "Blood InventoryReport"
Description: "Blood service stock snapshots and disposal reports by storage location, blood group and product type."
* ^status = #draft
* ^experimental = true
* obeys bir-1 and bir-2 and bir-3
* countType ^short = "Snapshot of stock or difference for disposal"
* operationType ^short = "Operation for a difference; absent for a snapshot"
* operationTypeReason ^short = "Reason for a difference; absent for a snapshot"
* reportedDateTime ^short = "Report time, or disposal time for a difference"
* reporter ^short = "Person or device reporting the inventory, with an optional practitioner role"
* reporter.extension contains $alternate-reference named reporterRole 0..1 MS
* reporter.extension[reporterRole] ^short = "Practitioner role of the reporter"
* reporter.extension[reporterRole].value[x] only Reference(UZCorePractitionerRole)
* inventoryListing.itemStatus 1..1 MS
* inventoryListing.item.category MS
* inventoryListing.item.category from BloodGroupRhVS (required)
* inventoryListing.item.item only CodeableReference(UZCoreInventoryItem or UZCoreBiologicallyDerivedProduct)
* inventoryListing.item.item from $blood-product-type-snomed-vs (required)

Invariant: bir-1
Description: "A difference requires both an operation type and a reason"
* severity = #error
* expression = "countType = 'difference' implies (operationType.exists() and operationTypeReason.exists())"

Invariant: bir-2
Description: "A snapshot has no operation type or reason"
* severity = #error
* expression = "countType = 'snapshot' implies (operationType.empty() and operationTypeReason.empty())"

Invariant: bir-3
Description: "Each snapshot item has a concept only; each difference item has an inventory item or blood product reference only"
* severity = #error
* expression = "inventoryListing.item.all(($this.item.concept.exists() and $this.item.reference.empty() and %resource.countType = 'snapshot') or ($this.item.reference.exists() and $this.item.concept.empty() and %resource.countType = 'difference'))"
