> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Tez boshlash {#quick-start}

Ushbu profil uchun keng tarqalgan API o'zaro ta'sirlari. So'rovlar JWT kirish tokenini talab qiladi - qarang: [Xavfsizlik va autentifikatsiya](https://dhp.uz/fhir/core/uz/api-access.html#security). `[base]` bu [FHIR server bazaviy URL manzili](https://dhp.uz/fhir/core/uz/api-access.html#endpoints); `|` kod tizimini qiymatdan ajratadi va URL'da `%7C` sifatida kodlanishi shart.

**Hisobotni server id bo'yicha o'qish**

```
GET [base]/InventoryReport/[id]
```

**Qidiruv**

```
GET [base]/InventoryReport?identifier=[system]|[value]
GET [base]/InventoryReport?item=http://snomed.info/sct|431069006&status=active
GET [base]/InventoryReport?item-reference=InventoryItem/[id]
```

**Hisobot yaratish**

```
POST [base]/InventoryReport
```

**Hisobotni yangilash**

```
PUT [base]/InventoryReport/[id]
If-Match: W/"2"
```

Yangilashda serverdan olingan versiyani `If-Match` da yuboring.

InventoryReport hali [CapabilityStatement](https://dhp.uz/fhir/core/uz/CapabilityStatement-DHPCapabilityStatement.html) ga kiritilmagan; yuqoridagi so'rovlar standart FHIR R5 qidiruv parametrlaridan foydalanadi.

### Tegishli materiallar

- [Qon xizmati](blood-service.html#stock)
- [Qon guruhi va rezus](ValueSet-blood-group-rh-vs.html), [mahsulot turi](https://dhp.uz/fhir/core/uz/ValueSet-blood-product-type-snomed-vs.html), [birliklar](https://dhp.uz/fhir/core/uz/ValueSet-inventory-unit-vs.html)
