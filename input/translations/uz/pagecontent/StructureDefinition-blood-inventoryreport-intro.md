> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Blood InventoryReport [UZ Core InventoryReport](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-inventoryreport.html) asosida saqlash joylaridagi qon zaxirasi va utilizatsiyani tavsiflaydi. [Qon xizmati](blood-service.html#stock) sahifasiga qarang.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](https://dhp.uz/fhir/core/uz/must-support.html)) - hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir Blood InventoryReport quyidagilarga ega bo'lishi kerak

Holat, hisob turi, hisobot vaqti va joy hamda holat ko'rsatilgan kamida bitta ro'yxat. Har bir satrda miqdor, snapshot uchun mahsulot turi yoki difference uchun inventar obyekti yoki qon mahsulotiga havola bo'ladi. Difference uchun operatsiya turi va sababi majburiy, snapshot uchun ular kiritilmaydi.

#### Har bir Blood InventoryReport quyidagilarni qo'llab-quvvatlashi kerak

- hisobot beruvchi va hisobot davri;
- ro'yxatdagi saqlash joyi, holat va hisob vaqti;
- har bir satrdagi toifa, miqdor va mahsulot turi yoki havola;
- izohlar, difference uchun esa operatsiya turi va sababi.

### JSON ni bosqichma-bosqich qurish

Snapshot uchun mahsulot turini `item.concept` da bering; utilizatsiyada esa utilizatsiya qilinayotgan aniq birlikni InventoryItem yoki BiologicallyDerivedProduct sifatida `item.reference` da ko'rsating. Bir xil zaxirani ham paketlarda, ham litrlarda berish uchun ikkita ro'yxat yuboring - biri paketlarda, ikkinchisi litrlarda; ikkalasi bir xil zaxirani tavsiflaydi, shuning uchun ularni qo'shmang. Nol miqdorli satrlar yuborilmaydi.

UZ Core asosiy profili `reporter` da PractitionerRole ga bevosita havola qilishga ruxsat bermaydi. Rolni `reporter` dagi standart [alternate-reference](http://hl7.org/fhir/extensions/StructureDefinition-alternate-reference.html) kengaytmasida, zarur bo'lsa shu Practitioner ga bevosita havola bilan birga ko'rsating. `reporter` ga PractitionerRole qo'shish HL7 da [FHIR-60038](https://jira.hl7.org/browse/FHIR-60038) sifatida kuzatilmoqda.

To'liq namunaviy nusxalar - [zaxira](InventoryReport-example-blood-inventory-snapshot.html) va [utilizatsiya](InventoryReport-example-blood-inventory-disposal.html) misollari.

#### Eng kichik snapshot

Bazaviy resurs `status`, `countType` va `reportedDateTime` ni, UZ Core `location` ko'rsatilgan ro'yxatni, ushbu profil `itemStatus` ni talab qiladi, har bir resurs esa o'z profilini `meta.profile` da ko'rsatadi:

```json
{
  "resourceType": "InventoryReport",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/blood-inventoryreport"] },
  "status": "active",
  "countType": "snapshot",
  "reportedDateTime": "2026-11-29T18:00:00+05:00",
  "inventoryListing": [ {
    "location": { "reference": "Location/[id]" },
    "itemStatus": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inventoryitem-inventory-status-cs",
      "code": "available"
    } ] },
    "item": [ {
      "quantity": { "value": 42, "unit": "Bag", "system": "http://snomed.info/sct", "code": "732982009" },
      "item": { "concept": { "coding": [ { "system": "http://snomed.info/sct", "code": "431069006" } ] } }
    } ]
  } ]
}
```

#### Qon guruhi, hisobot beruvchi roli va litrlar bilan snapshot

`item.category` ga qon guruhi va rezusni, `reporter` dagi kengaytmaga hisobot beruvchi rolini va xuddi shu zaxira uchun litrlardagi ikkinchi ro'yxatni qo'shing:

```json
{
  "resourceType": "InventoryReport",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/blood-inventoryreport"] },
  "status": "active",
  "countType": "snapshot",
  "reportedDateTime": "2026-11-29T18:00:00+05:00",
  "reporter": { "extension": [ {
    "url": "http://hl7.org/fhir/StructureDefinition/alternate-reference",
    "valueReference": { "reference": "PractitionerRole/[id]" }
  } ] },
  "inventoryListing": [ {
    "location": { "reference": "Location/[id]" },
    "itemStatus": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inventoryitem-inventory-status-cs",
      "code": "available"
    } ] },
    "item": [ {
      "category": { "coding": [ { "system": "http://snomed.info/sct", "code": "278149003" } ] },
      "quantity": { "value": 42, "unit": "Bag", "system": "http://snomed.info/sct", "code": "732982009" },
      "item": { "concept": { "coding": [ { "system": "http://snomed.info/sct", "code": "431069006" } ] } }
    } ]
  }, {
    "location": { "reference": "Location/[id]" },
    "itemStatus": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inventoryitem-inventory-status-cs",
      "code": "available"
    } ] },
    "item": [ {
      "category": { "coding": [ { "system": "http://snomed.info/sct", "code": "278149003" } ] },
      "quantity": { "value": 11, "unit": "L", "system": "http://unitsofmeasure.org", "code": "L" },
      "item": { "concept": { "coding": [ { "system": "http://snomed.info/sct", "code": "431069006" } ] } }
    } ]
  } ]
}
```

#### Utilizatsiya

Difference operatsiya turi va uning sababini qo'shadi, `itemStatus` ni `discarded` ga o'rnatadi va mahsulot turi o'rniga utilizatsiya qilinayotgan InventoryItem ga havola qiladi:

```json
{
  "resourceType": "InventoryReport",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/blood-inventoryreport"] },
  "status": "active",
  "countType": "difference",
  "operationType": { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inventory-operation-type-cs",
    "code": "invop-0001-00002"
  } ] },
  "operationTypeReason": { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inventory-operation-reason-cs",
    "code": "invrs-0001-00012"
  } ] },
  "reportedDateTime": "2026-11-29T15:20:00+05:00",
  "inventoryListing": [ {
    "location": { "reference": "Location/[id]" },
    "itemStatus": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inventoryitem-inventory-status-cs",
      "code": "discarded"
    } ] },
    "item": [ {
      "category": { "coding": [ { "system": "http://snomed.info/sct", "code": "278149003" } ] },
      "quantity": { "value": 1, "unit": "Bag", "system": "http://snomed.info/sct", "code": "732982009" },
      "item": { "reference": { "reference": "InventoryItem/[id]" } }
    } ]
  } ]
}
```

[Tez boshlash](#quick-start) bo'limiga qarang.
