> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Tez boshlash {#quick-start}

Ushbu profil uchun keng tarqalgan API o'zaro ta'sirlari. So'rovlar JWT kirish tokenini talab qiladi - qarang: [Xavfsizlik va autentifikatsiya](https://dhp.uz/fhir/core/uz/api-access.html#security). `[base]` bu [FHIR server bazaviy URL manzili](https://dhp.uz/fhir/core/uz/api-access.html#endpoints); `|` kod tizimini qiymatdan ajratadi va URL'da `%7C` sifatida kodlanishi shart.

**Dori yuborishni server id bo'yicha va uning oldingi versiyalarini o'qish**

```http
GET [base]/MedicationAdministration/[id]
GET [base]/MedicationAdministration/[id]/_history
```

**Qidiruv**

```http
GET [base]/MedicationAdministration?identifier=https://dhp.uz/fhir/core/sid/doc/uz/dmed-administration%7C[value]
GET [base]/MedicationAdministration?identifier=https://dhp.uz/fhir/core/sid/doc/uz/dmed-treatment-course%7C[value]
GET [base]/MedicationAdministration?patient=Patient/[id]&date=ge2026-09-01
GET [base]/MedicationAdministration?patient=Patient/[id]&status=not-done
GET [base]/MedicationAdministration?encounter=Encounter/[id]
GET [base]/MedicationAdministration?performer=PractitionerRole/[id]
```

`identifier` uchta identifikatordan istalganiga mos keladi, shuning uchun davolash kursi identifikatori kursning barcha dori yuborishlarini qaytaradi.

**Dori yuborishni qayd etish**

```http
POST [base]/MedicationAdministration
Content-Type: application/fhir+json
If-None-Exist: identifier=https://dhp.uz/fhir/core/sid/doc/uz/dmed-administration%7CADM-30814-01
```

```json
{
  "resourceType": "MedicationAdministration",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-medicationadministration"
    ],
    "source": "https://dhp.uz/fhir/source/dmed"
  },
  "identifier": [
    {
      "use": "official",
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-administration",
      "value": "ADM-30814-01"
    },
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-treatment-course",
      "value": "30814"
    },
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-treatment-course-order",
      "value": "30814-1"
    }
  ],
  "status": "completed",
  "medication": {
    "reference": {
      "reference": "Medication/example-prescription-course-medication"
    }
  },
  "subject": {
    "reference": "Patient/example-prescription-patient"
  },
  "occurenceDateTime": "2026-09-18T08:00:00+05:00",
  "recorded": "2026-09-18T08:01:00+05:00",
  "performer": [
    {
      "actor": {
        "reference": {
          "reference": "PractitionerRole/example-nurse-role"
        }
      }
    }
  ],
  "dosage": {
    "route": {
      "coding": [
        {
          "system": "http://snomed.info/sct",
          "code": "26643006"
        }
      ]
    },
    "dose": {
      "value": 1,
      "unit": "piece",
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-total-volume-local-units-cs",
      "code": "piece"
    }
  }
}
```

`If-None-Exist` yaratishni biznes identifikatoriga shartli qiladi: shu identifikatorli resurs allaqachon mavjud bo'lsa, server ikkinchisini yaratmaydi, shuning uchun takroriy yetkazish xavfsiz.

**Xato qayd etilgan dori yuborishni belgilash**

```http
PUT [base]/MedicationAdministration/[id]
Content-Type: application/fhir+json
If-Match: W/"1"
```

```json
{
  "resourceType": "MedicationAdministration",
  "id": "[id]",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-medicationadministration"
    ],
    "source": "https://dhp.uz/fhir/source/dmed"
  },
  "identifier": [
    {
      "use": "official",
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-administration",
      "value": "ADM-30814-01"
    },
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-treatment-course",
      "value": "30814"
    },
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-treatment-course-order",
      "value": "30814-1"
    }
  ],
  "status": "entered-in-error",
  "medication": {
    "reference": {
      "reference": "Medication/example-prescription-course-medication"
    }
  },
  "subject": {
    "reference": "Patient/example-prescription-patient"
  },
  "occurenceDateTime": "2026-09-18T08:00:00+05:00",
  "recorded": "2026-09-18T08:01:00+05:00",
  "performer": [
    {
      "actor": {
        "reference": {
          "reference": "PractitionerRole/example-nurse-role"
        }
      }
    }
  ],
  "dosage": {
    "route": {
      "coding": [
        {
          "system": "http://snomed.info/sct",
          "code": "26643006"
        }
      ]
    },
    "dose": {
      "value": 1,
      "unit": "piece",
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-total-volume-local-units-cs",
      "code": "piece"
    }
  }
}
```

`If-Match` oxirgi o'qishdagi ETag ni o'z ichiga oladi; resurs o'shandan beri o'zgargan bo'lsa, server `412 Precondition Failed` bilan javob beradi.

Qo'llab-quvvatlanadigan qidiruv parametrlarining to'liq ro'yxati [CapabilityStatement](https://dhp.uz/fhir/core/uz/CapabilityStatement-DHPCapabilityStatement.html) da keltirilgan.

### Bog'liq bo'limlar

- [UZ Core MedicationAdministration](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-medicationadministration.html) &middot; [Prescription MedicationRequest](StructureDefinition-prescription-medicationrequest.html) &middot; [Prescription Medication](StructureDefinition-prescription-medication.html) &middot; [Prescription Provenance](StructureDefinition-prescription-provenance.html) &middot; [Prescription MedicationDispense](StructureDefinition-prescription-medicationdispense.html)
- [Dori yuborish](prescription.html#administering-the-medicine) &middot; [Ma'lumotlarni yuborish](prescription.html#sending-the-data)
- [Must Support](https://dhp.uz/fhir/core/uz/must-support.html) &middot; [Umumiy tavsiyalar](https://dhp.uz/fhir/core/uz/general-guidance.html)
