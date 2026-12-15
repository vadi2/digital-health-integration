> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Tez boshlash {#quick-start}

Ushbu profil uchun keng tarqalgan API o'zaro ta'sirlari. So'rovlar JWT kirish tokenini talab qiladi - qarang: [Xavfsizlik va autentifikatsiya](https://dhp.uz/fhir/core/uz/api-access.html#security). `[base]` bu [FHIR server bazaviy URL manzili](https://dhp.uz/fhir/core/uz/api-access.html#endpoints); `|` kod tizimini qiymatdan ajratadi va URL'da `%7C` sifatida kodlanishi shart.

**Dori berishni server id bo'yicha va uning oldingi versiyalarini o'qish**

```http
GET [base]/MedicationDispense/[id]
GET [base]/MedicationDispense/[id]/_history
```

**Qidiruv**

```http
GET [base]/MedicationDispense?identifier=https://dhp.uz/fhir/core/sid/doc/uz/dmed-dispense%7C[value]
GET [base]/MedicationDispense?prescription=MedicationRequest/[id]
GET [base]/MedicationDispense?patient=Patient/[id]&status=completed
GET [base]/MedicationDispense?performer=PractitionerRole/[id]&whenhandedover=ge2026-09-01
GET [base]/MedicationDispense?identifier=https://mobile-api.aslbelgisi.uz/marking%7C[code]
# Mahsulotning barcha dori berishlari: avval GTIN bo'yicha uning partiya Medication lari...
GET [base]/Medication?identifier=https://mobile-api.aslbelgisi.uz/gtin%7C[gtin]&_elements=id
# ...so'ng shu partiyalardan istalganining dori berishlari
GET [base]/MedicationDispense?medication=Medication/[id1],Medication/[id2]
```

Bitta GTIN ning har bir partiya uchun bittadan bir nechta Medication i bo'lishi mumkin, shuning uchun birinchi qidiruv qaytargan barcha id larni sanab o'ting. GTIN va markirovka kodi bo'yicha qidiruv mahsulot yoki qadoqni dori berishlargacha kuzatish imkonini beradi; u dori berishni aniqlamaydi.

**Dori berishni yaratish**

```http
POST [base]/MedicationDispense
Content-Type: application/fhir+json
If-None-Exist: identifier=https://dhp.uz/fhir/core/sid/doc/uz/dmed-dispense%7CDISP-A00012076-01
```

```json
{
  "resourceType": "MedicationDispense",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-medicationdispense"
    ],
    "source": "https://dhp.uz/fhir/source/dmed"
  },
  "identifier": [
    {
      "use": "official",
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-dispense",
      "value": "DISP-A00012076-01"
    }
  ],
  "status": "completed",
  "medication": {
    "reference": {
      "reference": "Medication/example-prescription-medication-batch"
    }
  },
  "subject": {
    "reference": "Patient/example-prescription-patient"
  },
  "performer": [
    {
      "actor": {
        "reference": "PractitionerRole/example-pharmacist-role"
      }
    }
  ],
  "authorizingPrescription": [
    {
      "reference": "MedicationRequest/example-ordinary-prescription"
    }
  ],
  "quantity": {
    "value": 80,
    "unit": "piece",
    "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-total-volume-local-units-cs",
    "code": "piece"
  },
  "recorded": "2026-09-18T10:40:00+05:00",
  "whenHandedOver": "2026-09-18T10:40:00+05:00",
  "receiver": [
    {
      "reference": "Patient/example-prescription-patient"
    }
  ]
}
```

`If-None-Exist` yaratishni biznes identifikatoriga shartli qiladi: shu identifikatorli resurs allaqachon mavjud bo'lsa, server ikkinchisini yaratmaydi, shuning uchun takroriy yetkazish xavfsiz. Tranzaksiya Bundle ida xuddi shu so'rov `entry.request.ifNoneExist` da beriladi, [dori berish tranzaksiyasi](Bundle-example-prescription-dispense-transaction.html) dagi kabi. Yaratishni faqat dori berish identifikatoriga shartli qiling, hech qachon markirovka kodiga emas: markirovka kodlari bo'lmasligi mumkin, xato dori berish va uning o'rnini bosuvchisida esa kod bir xil bo'lishi mumkin.

**Xato qayd etilgan dori berishni belgilash**

```http
PUT [base]/MedicationDispense/[id]
Content-Type: application/fhir+json
If-Match: W/"1"
```

```json
{
  "resourceType": "MedicationDispense",
  "id": "[id]",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-medicationdispense"
    ],
    "source": "https://dhp.uz/fhir/source/dmed"
  },
  "identifier": [
    {
      "use": "official",
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-dispense",
      "value": "DISP-A00012076-01"
    }
  ],
  "status": "entered-in-error",
  "medication": {
    "reference": {
      "reference": "Medication/example-prescription-medication-batch"
    }
  },
  "subject": {
    "reference": "Patient/example-prescription-patient"
  },
  "performer": [
    {
      "actor": {
        "reference": "PractitionerRole/example-pharmacist-role"
      }
    }
  ],
  "authorizingPrescription": [
    {
      "reference": "MedicationRequest/example-ordinary-prescription"
    }
  ],
  "quantity": {
    "value": 80,
    "unit": "piece",
    "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-total-volume-local-units-cs",
    "code": "piece"
  },
  "recorded": "2026-09-18T10:40:00+05:00",
  "whenHandedOver": "2026-09-18T10:40:00+05:00",
  "receiver": [
    {
      "reference": "Patient/example-prescription-patient"
    }
  ]
}
```

`If-Match` oxirgi o'qishdagi ETag ni o'z ichiga oladi; resurs o'shandan beri o'zgargan bo'lsa, server `412 Precondition Failed` bilan javob beradi. Xuddi shu identifikatorli ChargeItem ham `entered-in-error` ga o'tkaziladi.

Qo'llab-quvvatlanadigan qidiruv parametrlarining to'liq ro'yxati [CapabilityStatement](https://dhp.uz/fhir/core/uz/CapabilityStatement-DHPCapabilityStatement.html) da keltirilgan.

### Bog'liq bo'limlar

- [UZ Core MedicationDispense](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-medication-dispense.html) &middot; [Prescription MedicationRequest](StructureDefinition-prescription-medicationrequest.html) &middot; [Prescription Medication](StructureDefinition-prescription-medication.html) &middot; [Prescription Provenance](StructureDefinition-prescription-provenance.html) &middot; [Prescription MedicationAdministration](StructureDefinition-prescription-medicationadministration.html)
- [Dori berish](prescription.html#dispensing-the-medicine) &middot; [Ma'lumotlarni yuborish](prescription.html#sending-the-data)
- [Must Support](https://dhp.uz/fhir/core/uz/must-support.html) &middot; [Umumiy tavsiyalar](https://dhp.uz/fhir/core/uz/general-guidance.html)
