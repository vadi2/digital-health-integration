> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Prescription MedicationRequest - elektron ambulator retseptdagi bitta buyurilgan dori: oddiy retsept yoki Davlat tibbiy sug'urta jamg'armasi dasturi qoplaydigan remburslanadigan retsept. U [UZ Core MedicationRequest](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-medicationrequest.html) asosida tuzilgan va shifokor retseptni imzolagandan keyin yuboriladi, shuning uchun `draft` ishlatilmaydi. Retsept bemorni ([Patient](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-patient.html)), retsept yozgan shifokorni ([PractitionerRole](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-practitioner-role.html)) va buyurilgan dorini ([Prescription Medication](StructureDefinition-prescription-medication.html)) ko'rsatadi; remburslanadigan retsept tashxisni ham `reason` da ko'rsatadi. Shifokor imzosi alohida [Prescription Provenance](StructureDefinition-prescription-provenance.html), dorixonadagi har bir topshirish esa retseptga murojaat qiluvchi [Prescription MedicationDispense](StructureDefinition-prescription-medicationdispense.html) bo'ladi. Retsept ma'lumotlarining ushbu profilga qanday moslashishi [Retsept yozish](prescription.html#writing-a-prescription) bo'limida, jarayonning har bir holati uchun status esa [Retsept holatlari](prescription.html#prescription-statuses) bo'limida keltirilgan.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](https://dhp.uz/fhir/core/uz/must-support.html)) - hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir Prescription MedicationRequest quyidagilarga ega bo'lishi shart

Har bir retseptda quyidagilar bo'lishi shart:

- `https://dhp.uz/fhir/source/dmed` qiymatli `meta.source`, undan keyin `#` fragmenti kelishi mumkin;
- `use` `official`, `type` `PLAC` va retsept raqamlarining qat'iy `system` i bilan `identifier` dagi retsept raqami;
- `status`, `order` niyati va `outpatient` toifasi;
- `medication`, bemor (`subject`), retsept yozilgan vaqt (`authoredOn`) va retsept yozgan shifokor (`requester`);
- kurs sanalari (`start` va `end` bilan `effectiveDosePeriod`);
- `timing.repeat.frequency`, `period` va `periodUnit`, `value`, `unit`, `system` va `code` bilan doza hamda yuborish yo'li (`route`) yoki, buyurilgan yo'l yuborish yo'lini emas, usulni bildirganda, usul (`method`) bilan kamida bitta `dosageInstruction`;
- berish uchun miqdor, UCUM kunlarida kutilayotgan ta'minlash muddati (`d`, ko'pi bilan 90) va retseptning amal qilish muddati (`start` va `end` bilan `validityPeriod`) bilan `dispenseRequest`.

Remburslanadigan retseptda `rembr-0001-00001` remburslanadigan buyurtma toifasi ham bo'ladi va `reason` bo'lishi shart.

#### Har bir Prescription MedicationRequest quyidagilarni qo'llab-quvvatlashi shart

- retsept raqami va retsept UUID si (`identifier`);
- status, uning o'zgarish sababi va vaqti (`status`, `statusReason`, `statusChanged`);
- ambulator va remburslash toifalari (`category`);
- dori (`medication`), bemor (`subject`) va retsept yozilgan qabul (`encounter`);
- retsept qachon va kim tomonidan yozilgani (`authoredOn`, `requester`) hamda dorini olishi mumkin bo'lgan ishonchli shaxs (UZ Core trustee kengaytmasi);
- klinik sabab yoki tashxis (`reason`) va remburslanadigan retsept uchun moliyalashtirish qarori (`insurance`);
- kurs sanalari (`effectiveDosePeriod`) va dozalash: bemor uchun ko'rsatmalar (`patientInstruction`), qabul qilish soni, kurs davomiyligi (`boundsDuration`), yuborish yo'li yoki usuli va doza;
- berish uchun miqdor, kutilayotgan ta'minlash muddati va retseptning amal qilish muddati (`dispenseRequest`).

### JSON ni bosqichma-bosqich qurish

Quyidagi misollar eng kichik yaroqli retseptdan to'liq oddiy retseptgacha boradi, so'ngra remburslanadigan retsept nima qo'shishini ko'rsatadi. To'liq namunaviy nusxalar - [oddiy](MedicationRequest-example-ordinary-prescription.html), [remburslanadigan](MedicationRequest-example-reimbursement-prescription.html), [qayta ishlashga qaytarilgan](MedicationRequest-example-prescription-on-hold.html), [bekor qilingan](MedicationRequest-example-prescription-cancelled.html) va [uzaytirilgan](MedicationRequest-example-prescription-renewed.html) retseptlar.

#### Eng kichik Prescription MedicationRequest

Profil retsept raqami, ambulator toifa, kurs sanalari, bitta dozalash ko'rsatmasi va berish so'rovini talab qiladi, har bir resurs esa o'z profilini `meta.profile` da ko'rsatadi. Validatsiyadan o'tish uchun shu yetarli:

```json
{
  "resourceType": "MedicationRequest",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-medicationrequest"
    ],
    "source": "https://dhp.uz/fhir/source/dmed"
  },
  "identifier": [
    {
      "use": "official",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "PLAC"
          }
        ]
      },
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-prescription",
      "value": "A00012076"
    }
  ],
  "status": "active",
  "intent": "order",
  "category": [
    {
      "coding": [
        {
          "system": "http://terminology.hl7.org/CodeSystem/medicationrequest-admin-location",
          "code": "outpatient"
        }
      ]
    }
  ],
  "medication": {
    "reference": {
      "reference": "Medication/example-prescription-medication"
    }
  },
  "subject": {
    "reference": "Patient/example-prescription-patient"
  },
  "authoredOn": "2026-09-17T09:00:00+05:00",
  "requester": {
    "reference": "PractitionerRole/example-prescriber-role"
  },
  "effectiveDosePeriod": {
    "start": "2026-09-17",
    "end": "2026-10-16"
  },
  "dosageInstruction": [
    {
      "timing": {
        "repeat": {
          "frequency": 3,
          "period": 1,
          "periodUnit": "d"
        }
      },
      "route": {
        "coding": [
          {
            "system": "http://snomed.info/sct",
            "code": "26643006"
          }
        ]
      },
      "doseAndRate": [
        {
          "doseQuantity": {
            "value": 1,
            "unit": "piece",
            "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-total-volume-local-units-cs",
            "code": "piece"
          }
        }
      ]
    }
  ],
  "dispenseRequest": {
    "validityPeriod": {
      "start": "2026-09-17",
      "end": "2026-12-15"
    },
    "quantity": {
      "value": 90,
      "unit": "piece",
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-total-volume-local-units-cs",
      "code": "piece"
    },
    "expectedSupplyDuration": {
      "value": 30,
      "unit": "day",
      "system": "http://unitsofmeasure.org",
      "code": "d"
    }
  }
}
```

`medication` `CodeableReference` turida, shuning uchun Medication ga havola `reference` ichida joylashadi. Doza va miqdorlar UZ Core `piece` birligidan foydalanadi; ta'minlash muddati UCUM kunlarida beriladi va 90 dan oshmasligi kerak. Retsept raqamini shifokor tizimi beradi, shuning uchun u qat'iy `PLAC` turiga ega.

#### Oddiy retsept

Oilaviy shifokor gonartroz uchun 30 kun davomida kuniga uch marta bittadan paratsetamol tabletkasini buyuradi:

```json
{
  "resourceType": "MedicationRequest",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-medicationrequest"
    ],
    "source": "https://dhp.uz/fhir/source/dmed"
  },
  "identifier": [
    {
      "use": "official",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "PLAC"
          }
        ]
      },
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-prescription",
      "value": "A00012076"
    },
    {
      "use": "secondary",
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-prescription-uuid",
      "value": "8fe0325e-79bb-4f0c-9e8a-3f47523578d1"
    }
  ],
  "status": "active",
  "intent": "order",
  "category": [
    {
      "coding": [
        {
          "system": "http://terminology.hl7.org/CodeSystem/medicationrequest-admin-location",
          "code": "outpatient",
          "display": "Outpatient"
        }
      ]
    }
  ],
  "medication": {
    "reference": {
      "reference": "Medication/example-prescription-medication"
    }
  },
  "subject": {
    "reference": "Patient/example-prescription-patient",
    "display": "Example patient"
  },
  "authoredOn": "2026-09-17T09:00:00+05:00",
  "requester": {
    "reference": "PractitionerRole/example-prescriber-role",
    "display": "Family doctor"
  },
  "reason": [
    {
      "concept": {
        "coding": [
          {
            "system": "http://hl7.org/fhir/sid/icd-10",
            "code": "M17.9",
            "display": "Gonarthrosis, unspecified"
          }
        ]
      },
      "reference": {
        "reference": "Condition/example-prescription-condition",
        "display": "Clinical indication"
      }
    }
  ],
  "effectiveDosePeriod": {
    "start": "2026-09-17",
    "end": "2026-10-16"
  },
  "dosageInstruction": [
    {
      "patientInstruction": "Take one tablet three times a day for 30 days.",
      "timing": {
        "repeat": {
          "boundsDuration": {
            "value": 30,
            "unit": "day",
            "system": "http://unitsofmeasure.org",
            "code": "d"
          },
          "frequency": 3,
          "period": 1,
          "periodUnit": "d"
        }
      },
      "route": {
        "coding": [
          {
            "system": "http://snomed.info/sct",
            "code": "26643006",
            "display": "Oral route"
          }
        ]
      },
      "doseAndRate": [
        {
          "doseQuantity": {
            "value": 1,
            "unit": "piece",
            "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-total-volume-local-units-cs",
            "code": "piece"
          }
        }
      ]
    }
  ],
  "dispenseRequest": {
    "validityPeriod": {
      "start": "2026-09-17",
      "end": "2026-12-15"
    },
    "quantity": {
      "value": 90,
      "unit": "piece",
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-total-volume-local-units-cs",
      "code": "piece"
    },
    "expectedSupplyDuration": {
      "value": 30,
      "unit": "day",
      "system": "http://unitsofmeasure.org",
      "code": "d"
    }
  }
}
```

`reason` XKT-10 tashxisini va bemorning holatini ([Condition](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-condition.html)) ko'rsatadi. Kurs davomiyligi (`boundsDuration`) va kurs sanalari (`effectiveDosePeriod`) retseptning amal qilish muddatidan (`dispenseRequest.validityPeriod`) alohida saqlanadi; u uzunroq bo'lib, bemorga dorini olishga vaqt beradi. Retsept UUID si `use` `secondary` bo'lgan ikkinchi identifikator hisoblanadi.

#### Remburslanadigan retsept

[Remburslanadigan retsept](MedicationRequest-example-reimbursement-prescription.html) xuddi shunday quriladi. U `category` ga remburslanadigan buyurtma kodini qo'shadi va `reason` da bemorga remburslash huquqini beradigan tashxisni ko'rsatishi shart; faqat shu elementlar farq qiladi:

```json
{
  "category": [
    {
      "coding": [
        {
          "system": "http://terminology.hl7.org/CodeSystem/medicationrequest-admin-location",
          "code": "outpatient",
          "display": "Outpatient"
        }
      ]
    },
    {
      "coding": [
        {
          "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-request-order-type-cs",
          "code": "rembr-0001-00001",
          "display": "Reimburseable Order"
        }
      ]
    }
  ],
  "reason": [
    {
      "reference": {
        "reference": "Condition/example-reimbursement-condition",
        "display": "Diagnosis covered by the reimbursement programme"
      }
    }
  ]
}
```

Tekshiruvchi retseptni shifokorga qaytarganda uning statusi `on-hold` bo'ladi, sabab esa `statusReason.text` da ko'rsatiladi; bekor qilingan retsept `cancelled` statusiga, `statusReason` dagi kodlangan sababga va `statusChanged` dagi o'zgarish vaqtiga ega. Reimbursement integratsiyasining moliyalashtirish qarori keyinroq `insurance` ga qo'shiladi va statusni o'zgartirmaydi.

API chaqiruvlari misollari ushbu sahifa pastidagi [Tez boshlash](#quick-start) bo'limida keltirilgan.
