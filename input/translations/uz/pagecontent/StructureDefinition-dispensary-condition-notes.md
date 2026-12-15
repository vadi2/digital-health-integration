> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Tez boshlash {#quick-start}

Ushbu profil uchun keng tarqalgan API amallari. So'rovlar JWT kirish tokenini talab qiladi - [Xavfsizlik va autentifikatsiya](https://dhp.uz/fhir/core/uz/api-access.html#security) ga qarang. `[base]` - [FHIR server bazaviy URL manzili](https://dhp.uz/fhir/core/uz/api-access.html#endpoints); `|` kodlar tizimini qiymatdan ajratadi va URL da `%7C` sifatida kodlanishi shart.

**Holatni server id bo'yicha va uning oldingi versiyalarini o'qish**

```
GET [base]/Condition/[id]
GET [base]/Condition/[id]/_history
```

**Qidiruv**

```
GET [base]/Condition?patient=Patient/[id]&_profile=https://dhp.uz/fhir/integrations/StructureDefinition/dispensary-condition
GET [base]/Condition?patient=Patient/[id]&code=http://hl7.org/fhir/sid/icd-10|I21.9
GET [base]/Condition?patient=Patient/[id]&clinical-status=active
GET [base]/EpisodeOfCare?patient=Patient/[id]&status=active
```

Birinchi so'rov bemorning dispanser tashxislarini qaytaradi, ikkinchisi bitta tashxis borligini tekshiradi. Oxirgi so'rov bemorning faol yordam epizodlarini qaytaradi; dispanser kuzatuvi o'z tashxisiga `diagnosis.condition` da havola qiladi.

Condition da kechish va epizodiklik kengaytmalari bo'yicha qidiruv parametri yo'q; ularni topilgan holatlardan o'qing.

**Holat yaratish**

```
POST [base]/Condition
{
  "resourceType": "Condition",
  "meta": { "profile": [ "https://dhp.uz/fhir/integrations/StructureDefinition/dispensary-condition" ] },
  "extension": [ { "url": "http://hl7.org/fhir/StructureDefinition/condition-diseaseCourse",
                   "valueCodeableConcept": { ... } } ],
  "clinicalStatus": { ... },
  "code": { "coding": [ { "system": "http://hl7.org/fhir/sid/icd-10", "code": "I21.9" } ] },
  "subject": { "reference": "Patient/[id]" },
  ...
}
```

**Holatni yangilash** (masalan, kasallik remissiyaga o'tganda)

```
PUT [base]/Condition/[id]
If-Match: W/"2"   # the ETag from your last read; 412 if it changed since
{
  "resourceType": "Condition",
  "id": "[id]",
  "meta": { "profile": [ "https://dhp.uz/fhir/integrations/StructureDefinition/dispensary-condition" ] },
  "clinicalStatus": { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/condition-clinical",
                                    "code": "remission" } ] },
  ...
}
```

Qo'llab-quvvatlanadigan qidiruv parametrlarining to'liq ro'yxati [CapabilityStatement](https://dhp.uz/fhir/core/uz/CapabilityStatement-DHPCapabilityStatement.html#Condition1-15) da keltirilgan.

### Bog'liq bo'limlar

- [UZ Core Condition](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-condition.html) &middot; [UZ Core EpisodeOfCare](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-episodeofcare.html)
- [condition-diseaseCourse](https://hl7.org/fhir/extensions/StructureDefinition-condition-diseaseCourse.html) &middot; [Dispensary Disease Episodicity](StructureDefinition-dispensary-disease-episodicity.html) &middot; [DMED - DHP ConceptMap](ConceptMap-dmed-dispensary-disease-nature-to-dhp.html)
- [Must Support](https://dhp.uz/fhir/core/uz/must-support.html) &middot; [Umumiy tavsiyalar](https://dhp.uz/fhir/core/uz/general-guidance.html)
