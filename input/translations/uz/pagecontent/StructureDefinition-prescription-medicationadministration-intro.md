> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Prescription MedicationAdministration hamshira yoki boshqa xodim davolash kursi davomida poliklinika yoki shifoxonada bemorga yuborgan dozani qayd etadi. U [UZ Core MedicationAdministration](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-medicationadministration.html) asosida tuzilgan. Dori yuborishlar elektron retseptlarga bog'liq emas, shuning uchun `request` ishlatilmaydi, uyda dorini mustaqil qabul qilish esa qayd etilmaydi. Har bir dori yuborish davolash kursi va kurs buyurtmasi identifikatorlarini o'z ichiga oladi, DHP da mavjud bo'lsa, `basedOn` da kurs rejasiga ([CarePlan](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-careplan.html)) va qabulga ([Encounter](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-encounter.html)) murojaat qiladi. Dori - u olingan bo'lim zaxirasi birligining [Prescription Medication](StructureDefinition-prescription-medication.html) i. Dori yuborish ma'lumotlarining ushbu profilga qanday moslashishi [Dori yuborish](prescription.html#administering-the-medicine) bo'limida keltirilgan.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](https://dhp.uz/fhir/core/uz/must-support.html)) - hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir Prescription MedicationAdministration quyidagilarga ega bo'lishi shart

Har bir dori yuborishda quyidagilar bo'lishi shart:

- `https://dhp.uz/fhir/source/dmed` qiymatli `meta.source`, undan keyin `#` fragmenti kelishi mumkin;
- har biri o'zining qat'iy `system` i va `value` ga ega uchta identifikator: dori yuborish (`use` `official` bilan), davolash kursi va kurs buyurtmasi;
- `status`, `medication` va bemor ([Patient](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-patient.html), `subject`);
- doza yuborilgan vaqt (`occurenceDateTime`) va qayd etilgan vaqt (`recorded`);
- dozani kim yuborgani (`performer.actor`, [PractitionerRole](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-practitioner-role.html));
- doza (`value`, `unit`, `system` va `code`) va yuborish yo'li (`route`) yoki, yo'li yo'q ikki yuborish usuli uchun, usul (`method`) bilan `dosage`.

#### Har bir Prescription MedicationAdministration quyidagilarni qo'llab-quvvatlashi shart

- dori yuborish, davolash kursi va kurs buyurtmasi identifikatorlari (`identifier`);
- status va yuborilmagan doza uchun sabab (`status`, `statusReason`);
- dori (`medication`), bemor (`subject`), davolash kursi (`basedOn`) va qabul (`encounter`);
- yuborish va qayd etish vaqti (`occurenceDateTime`, `recorded`) va dozani kim yuborgani (`performer`);
- dozalash: matn, yuborish yo'li, usuli va doza (`dosage`).

### JSON ni bosqichma-bosqich qurish

Quyidagi misollar eng kichik yaroqli dori yuborishdan to'liq dori yuborishgacha boradi. To'liq namunaviy nusxalar - [yuborilgan doza](MedicationAdministration-example-prescription-administration.html) va [yuborilmagan doza](MedicationAdministration-example-prescription-administration-not-done.html).

#### Eng kichik Prescription MedicationAdministration

Profil uchta identifikator, dori, bemor, vaqtlar, ijrochi, doza va yuborish yo'li yoki usulini talab qiladi, har bir resurs esa o'z profilini `meta.profile` da ko'rsatadi. Validatsiyadan o'tish uchun shu yetarli:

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

`occurenceDateTime` - elementning R5 dagi yozilishi. `performer.actor` `CodeableReference` turida, shuning uchun PractitionerRole `reference` ichida joylashadi.

#### Davolash kursidagi doza

Hamshira ambulator qabulda boshlangan davolash kursining birinchi kunida bemorga og'iz orqali bitta paratsetamol tabletkasini beradi:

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
  "basedOn": [
    {
      "reference": "CarePlan/example-prescription-treatment-course",
      "display": "Treatment course"
    }
  ],
  "status": "completed",
  "medication": {
    "concept": {
      "coding": [
        {
          "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inn-medication-name-cs",
          "code": "005325",
          "display": "paracetamol"
        }
      ]
    },
    "reference": {
      "reference": "Medication/example-prescription-course-medication"
    }
  },
  "subject": {
    "reference": "Patient/example-prescription-patient",
    "display": "Example patient"
  },
  "encounter": {
    "reference": "Encounter/example-prescription-appointment"
  },
  "occurenceDateTime": "2026-09-18T08:00:00+05:00",
  "recorded": "2026-09-18T08:01:00+05:00",
  "performer": [
    {
      "actor": {
        "reference": {
          "reference": "PractitionerRole/example-nurse-role",
          "display": "Example nurse"
        }
      }
    }
  ],
  "dosage": {
    "text": "One tablet administered orally",
    "route": {
      "coding": [
        {
          "system": "http://snomed.info/sct",
          "code": "26643006",
          "display": "Oral route"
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

`medication` XPN kodini ham, bo'lim zaxirasi Medication ini ham o'z ichiga oladi. `basedOn` va `encounter` to'ldirilgan, chunki kurs ambulator qabulda boshlangan va DHP da uning CarePlan va Encounter i mavjud; boshqa kurslar uchun dori yuborishlarni faqat identifikatorlar bog'laydi. Yuborish usuli yo'lni emas, usulni bildirganda uning kodi yo'l bilan birga `dosage.method` da beriladi. Yuborilmagan doza [yuborilmagan doza](MedicationAdministration-example-prescription-administration-not-done.html) misolidagi kabi `not-done` statusiga va `statusReason` dagi sababga ega.

API chaqiruvlari misollari ushbu sahifa pastidagi [Tez boshlash](#quick-start) bo'limida keltirilgan.
