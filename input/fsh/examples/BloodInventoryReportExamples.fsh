Instance: example-blood-inventory-snapshot
InstanceOf: BloodInventoryReport
Title: "Example Blood InventoryReport - Stock Snapshot"
Description: "Stock of group A Rh positive red blood cells reported in bags and litres."
Usage: #example
* language = #uz
* status = #active
* countType = #snapshot
* reportedDateTime = "2026-11-29T18:00:00+05:00"
* reporter.extension[reporterRole].valueReference = Reference(PractitionerRole/example-blood-service-expeditor-role)
* inventoryListing[0].location = Reference(Location/example-blood-service-laboratory)
* inventoryListing[0].itemStatus = $inventory-status-cs#available "Mavjud"
* inventoryListing[0].item[0].category = $sct#278149003
* inventoryListing[0].item[0].quantity = $sct#732982009 "Bag"
* inventoryListing[0].item[0].quantity.value = 42
* inventoryListing[0].item[0].item.concept = $sct#431069006
* inventoryListing[1].location = Reference(Location/example-blood-service-laboratory)
* inventoryListing[1].itemStatus = $inventory-status-cs#available "Mavjud"
* inventoryListing[1].item[0].category = $sct#278149003
* inventoryListing[1].item[0].quantity = 11 'L' "L"
* inventoryListing[1].item[0].item.concept = $sct#431069006

Instance: example-blood-inventory-disposal
InstanceOf: BloodInventoryReport
Title: "Example Blood InventoryReport - Disposal"
Description: "Disposal of one unsuitable blood inventory item, reported in bags and litres."
Usage: #example
* language = #uz
* status = #active
* countType = #difference
* operationType = $inventory-operation-type-cs#invop-0001-00002 "Chiqim"
* operationTypeReason = $inventory-operation-reason-cs#invrs-0001-00012 "Hisobdan chiqarish: sifatsiz"
* reportedDateTime = "2026-11-29T15:20:00+05:00"
* reporter.extension[reporterRole].valueReference = Reference(PractitionerRole/example-blood-service-expeditor-role)
* inventoryListing[0].location = Reference(Location/example-blood-service-laboratory)
* inventoryListing[0].itemStatus = $inventory-status-cs#discarded "Utilizatsiya qilindi"
* inventoryListing[0].item[0].category = $sct#278149003
* inventoryListing[0].item[0].quantity = $sct#732982009 "Bag"
* inventoryListing[0].item[0].quantity.value = 1
* inventoryListing[0].item[0].item = Reference(InventoryItem/example-blood-inventory-item-rbc)
* inventoryListing[1].location = Reference(Location/example-blood-service-laboratory)
* inventoryListing[1].itemStatus = $inventory-status-cs#discarded "Utilizatsiya qilindi"
* inventoryListing[1].item[0].category = $sct#278149003
* inventoryListing[1].item[0].quantity = 0.263 'L' "L"
* inventoryListing[1].item[0].item = Reference(InventoryItem/example-blood-inventory-item-rbc)

Instance: example-blood-inventory-item-rbc
InstanceOf: UZCoreInventoryItem
Title: "Example Blood Inventory Item - Red Blood Cells Unit"
Description: "A bag of red blood cells at the blood service laboratory, disposed of after a quality failure."
Usage: #example
* language = #uz
* identifier[inventoryItem].system = "https://dhp.uz/fhir/core/sid/doc/uz/inventory-item"
* identifier[inventoryItem].value = "QX-2026-001274"
* status = #active
* category[bloodProductType] = $sct#431069006
* responsibleOrganization.role = https://terminology.dhp.uz/fhir/core/CodeSystem/inventoryitem-responsible-organization-role-cs#manufacturer
* responsibleOrganization.organization = Reference(Organization/xonobod-medical-association)
* inventoryStatus[nationalStatus] = $inventory-status-cs#discarded "Utilizatsiya qilindi"
* baseUnit = $sct#732982009 "Bag"
* netContent = 263 'mL' "mL"
* instance.expiry = "2026-12-20"
* instance.location = Reference(Location/example-blood-service-laboratory)
