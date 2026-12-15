> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Tez boshlash {#quick-start}

Ushbu profil uchun keng tarqalgan API o'zaro ta'sirlari. So'rovlar JWT kirish tokenini talab qiladi - qarang: [Xavfsizlik va autentifikatsiya](https://dhp.uz/fhir/core/uz/api-access.html#security). `[base]` bu [FHIR server bazaviy URL manzili](https://dhp.uz/fhir/core/uz/api-access.html#endpoints); `|` kod tizimini qiymatdan ajratadi va URL'da `%7C` sifatida kodlanishi shart.

**Natijani server id bo'yicha o'qish**

```
GET [base]/Observation/[id]
```

**Qidiruv**

```
GET [base]/Observation?identifier=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-result%7C[value]
GET [base]/Observation?specimen=Specimen/[id]
GET [base]/Observation?subject=Location/[id]&component-code=https://terminology.dhp.uz/fhir/integrations/CodeSystem/sanitary-lab-indicator-cs%7Csanind-0001-00413
GET [base]/Observation?based-on=ServiceRequest/[id]
```

**Natija yaratish**

```
POST [base]/Observation
```

**Natijani Location ga bog'lash va ogohlantirish darajasini qo'shish** (natija kelgandan keyin PHR menejeri)

```
PUT [base]/Observation/[id]
If-Match: W/"2"
```

Yangilashda `If-Match` da serverdan olingan versiyani ko'rsating. Qo'llab-quvvatlanadigan qidiruv parametrlarining to'liq ro'yxati [CapabilityStatement](https://dhp.uz/fhir/core/uz/CapabilityStatement-DHPCapabilityStatement.html#Observation1-9) da keltirilgan.

### Bog'liq bo'limlar

- [UZ Core Observation](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-observation.html) &middot; [UZ Core Location](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-location.html)
- [Sanitary Laboratory ServiceRequest](StructureDefinition-sanitary-lab-servicerequest.html) &middot; [Sanitary Laboratory Specimen](StructureDefinition-sanitary-lab-specimen.html) &middot; [Sanitary Laboratory DiagnosticReport](StructureDefinition-sanitary-lab-diagnosticreport.html)
- [Sanitary laboratory indicator](ValueSet-sanitary-lab-indicator-vs.html) &middot; [Sanitary research types](ValueSet-sanitary-research-type-vs.html) &middot; [Moslik holatidan interpretatsiyaga](ConceptMap-sanitary-lab-compliance-status-to-interpretation.html) &middot; [Sanitariya laboratoriyasi natija raqami](NamingSystem-sanitary-lab-result-number-system.html)
