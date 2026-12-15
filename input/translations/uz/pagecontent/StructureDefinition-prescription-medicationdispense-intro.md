> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Prescription MedicationDispense - dorixonaning elektron retsept bo'yicha bitta dori topshirishi yoki dori berishni rad etishi. U [UZ Core MedicationDispense](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-medication-dispense.html) asosida tuzilgan. U `authorizingPrescription` da [Prescription MedicationRequest](StructureDefinition-prescription-medicationrequest.html) ga va topshirilgan partiyaning [Prescription Medication](StructureDefinition-prescription-medication.html) iga murojaat qiladi. Oddiy retsept qismlarga bo'lib berilishi mumkin, shuning uchun unda bir nechta dori berish bo'lishi mumkin; remburslanadigan retsept to'liq beriladi. Har bir dori berishning sotuv summasi - xuddi shu identifikatorli alohida [UZ Core ChargeItem](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-chargeitem.html). Dori berish ma'lumotlarining ushbu profilga qanday moslashishi [Dori berish](prescription.html#dispensing-the-medicine) bo'limida keltirilgan.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](https://dhp.uz/fhir/core/uz/must-support.html)) - hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir Prescription MedicationDispense quyidagilarga ega bo'lishi shart

Har bir dori berishda quyidagilar bo'lishi shart:

- `https://dhp.uz/fhir/source/dmed` qiymatli `meta.source`, undan keyin `#` fragmenti kelishi mumkin;
- `use` `official` va dori berishlarning qat'iy `system` i bilan `identifier` dagi dori berish identifikatori;
- `status`, `medication` va bemor (`subject`);
- farmatsevt (`performer.actor`), retsept (`authorizingPrescription`) va dori berish qayd etilgan vaqt (`recorded`).

`completed` dori berishda miqdor (`value`, `unit`, `system` va `code`), topshirish vaqti (`whenHandedOver`) va oluvchi (`receiver`) ham bo'lishi shart. `declined` dori berishda `notPerformedReason` bo'lishi va `whenHandedOver` bo'lmasligi shart. Qadoq markirovka kodi yuborilganda o'zining qat'iy `system` i va `value` ga ega bo'ladi, `use` esa bo'lmaydi.

#### Har bir Prescription MedicationDispense quyidagilarni qo'llab-quvvatlashi shart

- dori berish identifikatori va topshirilgan qadoqlarning markirovka kodlari (`identifier`);
- status (`status`) va ambulator toifa (`category`);
- dori (`medication`), bemor (`subject`) va farmatsevt (`performer`);
- retsept (`authorizingPrescription`);
- topshirilgan miqdor (`quantity`), qayd etish va topshirish vaqti (`recorded`, `whenHandedOver`) va oluvchi (`receiver`).

### JSON ni bosqichma-bosqich qurish

Quyidagi misollar eng kichik yaroqli bajarilgan dori berishdan to'liq dori berishgacha, so'ngra rad etilgan dori berishgacha boradi. To'liq namunaviy nusxalar - [bajarilgan dori berish](MedicationDispense-example-prescription-dispense.html) va [rad etilgan dori berish](MedicationDispense-example-prescription-dispense-declined.html).

#### Eng kichik Prescription MedicationDispense

Bajarilgan dori berishga identifikator, dori, bemor, farmatsevt va retseptdan tashqari miqdor, topshirish vaqti va oluvchi kerak, har bir resurs esa o'z profilini `meta.profile` da ko'rsatadi. Validatsiyadan o'tish uchun shu yetarli:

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

`authorizingPrescription` aynan bitta retseptni ko'rsatadi. Miqdor retseptdagi kabi UZ Core `piece` birligidan foydalanadi.

#### Bajarilgan dori berish

Farmatsevt bitta partiyadan buyurilgan 90 ta tabletkadan 80 tasini topshiradi; qolganini keyinroq berish mumkin:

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
    },
    {
      "system": "https://mobile-api.aslbelgisi.uz/marking",
      "value": "010950600013435221DEMO-PACK-001"
    },
    {
      "system": "https://mobile-api.aslbelgisi.uz/marking",
      "value": "010950600013435221DEMO-PACK-002"
    }
  ],
  "status": "completed",
  "category": [
    {
      "coding": [
        {
          "system": "http://hl7.org/fhir/medicationdispense-admin-location",
          "code": "outpatient",
          "display": "Outpatient"
        }
      ]
    }
  ],
  "medication": {
    "reference": {
      "reference": "Medication/example-prescription-medication-batch"
    }
  },
  "subject": {
    "reference": "Patient/example-prescription-patient",
    "display": "Example patient"
  },
  "performer": [
    {
      "actor": {
        "reference": "PractitionerRole/example-pharmacist-role",
        "display": "Example pharmacist"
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
      "reference": "Patient/example-prescription-patient",
      "display": "Example patient"
    }
  ]
}
```

Har bir markirovka kodi topshirilgan bitta qadoqni bildiradi, mahsulot GTIN i esa partiya Medication ida ko'rsatiladi. Dori berishni faqat dori berish identifikatori aniqlaydi: dori berishlarni yangilash yoki takrorlarini aniqlash uchun markirovka kodlari yoki partiyadan foydalanmang. Markirovka kodlari bo'lmasligi mumkin, shuning uchun ularsiz dori berish rad etilmaydi va miqdor ulardan chiqarilmaydi. Xato qayd etilgan dori berish ChargeItem i bilan birga `entered-in-error` ga o'tkaziladi.

#### Rad etilgan dori berish

Dorixona dori bera olmasa, sabab ko'rsatilgan va topshirishsiz `declined` dori berishni yuboradi:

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
      "value": "DISP-A00012076-02"
    }
  ],
  "status": "declined",
  "notPerformedReason": {
    "concept": {
      "coding": [
        {
          "system": "http://hl7.org/fhir/CodeSystem/medicationdispense-status-reason",
          "code": "frr04",
          "display": "Product unavailable"
        }
      ]
    }
  },
  "medication": {
    "reference": {
      "reference": "Medication/example-prescription-medication"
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
  "recorded": "2026-09-19T09:15:00+05:00"
}
```

API chaqiruvlari misollari ushbu sahifa pastidagi [Tez boshlash](#quick-start) bo'limida keltirilgan.
