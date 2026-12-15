> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Prescription Provenance shifokorning retseptning bitta versiyasiga qo'ygan imzosini qayd etadi. U [UZ Core Provenance](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-provenance.html) emas, balki asosiy Provenance asosida tuzilgan, chunki UZ Core Provenance hozircha `target` sifatida MedicationRequest ga ruxsat bermaydi, va UZ Core faoliyat turlari bog'lanishini saqlaydi. U retsept imzolanganda [Prescription MedicationRequest](StructureDefinition-prescription-medicationrequest.html) bilan birga, tahrirdan keyin qayta imzolanganda esa yangi Provenance sifatida yana yuboriladi; status o'zgarishlari va tasdiqlashlar bu yerda qayd etilmaydi. Imzo ma'lumotlarining ushbu profilga qanday moslashishi [Retseptni imzolash](prescription.html#signing-the-prescription) bo'limida keltirilgan.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](https://dhp.uz/fhir/core/uz/must-support.html)) - hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir Prescription Provenance quyidagilarga ega bo'lishi shart

Har bir Provenance da quyidagilar bo'lishi shart:

- `https://dhp.uz/fhir/source/dmed` qiymatli `meta.source`, undan keyin `#` fragmenti kelishi mumkin;
- `target` dagi imzolangan resurs;
- imzolash vaqti (`occurredDateTime`) va qayd etilgan vaqt (`recorded`);
- [UZ Core provenance faoliyat turlari](https://dhp.uz/fhir/core/uz/ValueSet-provenance-activity-types-vs.html) dan faoliyat (`activity`);
- bemor (`patient`);
- `type` va `who` dagi [PractitionerRole](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-practitioner-role.html) bilan kamida bitta ishtirokchi (`agent`).

`signature` yuborilganda unda `type`, `when`, `who`, `targetFormat`, `sigFormat` va `data` bo'lishi shart.

#### Har bir Prescription Provenance quyidagilarni qo'llab-quvvatlashi shart

- imzolangan retsept (`target`);
- imzolash va qayd etish vaqti (`occurredDateTime`, `recorded`);
- faoliyat (`activity`) va bemor (`patient`);
- imzolovchi va uning roli (`agent.type`, `agent.who`);
- turi, vaqti, imzolovchisi, formatlari va ma'lumotlari bilan raqamli imzo (`signature`).

### JSON ni bosqichma-bosqich qurish

Quyidagi misollar eng kichik yaroqli Provenance dan to'liq imzogacha boradi. To'liq namunaviy nusxa - [retsept imzosi](Provenance-example-prescription-signature.html).

#### Eng kichik Prescription Provenance

Profil imzolangan resurs, vaqtlar, faoliyat, bemor va muallifni talab qiladi, har bir resurs esa o'z profilini `meta.profile` da ko'rsatadi. Validatsiyadan o'tish uchun shu yetarli:

```json
{
  "resourceType": "Provenance",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-provenance"
    ],
    "source": "https://dhp.uz/fhir/source/dmed"
  },
  "target": [
    {
      "reference": "MedicationRequest/example-ordinary-prescription"
    }
  ],
  "occurredDateTime": "2026-09-17T09:01:00+05:00",
  "recorded": "2026-09-17T09:01:05+05:00",
  "activity": {
    "coding": [
      {
        "system": "http://terminology.hl7.org/CodeSystem/v3-DocumentCompletion",
        "code": "LA"
      }
    ]
  },
  "patient": {
    "reference": "Patient/example-prescription-patient"
  },
  "agent": [
    {
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/provenance-participant-type",
            "code": "author"
          }
        ]
      },
      "who": {
        "reference": "PractitionerRole/example-prescriber-role"
      }
    }
  ]
}
```

`LA` (yuridik tasdiqlangan) - imzolangan retsept uchun faoliyat, `author` ishtirokchi turi esa retsept yozgan shifokorni bildiradi.

#### Imzolangan retsept

Shifokor retseptni yozganidan bir daqiqa keyin imzolaydi:

```json
{
  "resourceType": "Provenance",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-provenance"
    ],
    "source": "https://dhp.uz/fhir/source/dmed"
  },
  "target": [
    {
      "reference": "MedicationRequest/example-ordinary-prescription"
    }
  ],
  "occurredDateTime": "2026-09-17T09:01:00+05:00",
  "recorded": "2026-09-17T09:01:05+05:00",
  "activity": {
    "coding": [
      {
        "system": "http://terminology.hl7.org/CodeSystem/v3-DocumentCompletion",
        "code": "LA",
        "display": "legally authenticated"
      }
    ]
  },
  "patient": {
    "reference": "Patient/example-prescription-patient",
    "display": "Example patient"
  },
  "agent": [
    {
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/provenance-participant-type",
            "code": "author",
            "display": "Author"
          }
        ]
      },
      "who": {
        "reference": "PractitionerRole/example-prescriber-role",
        "display": "Family doctor"
      }
    }
  ],
  "signature": [
    {
      "type": [
        {
          "system": "urn:iso-astm:E1762-95:2013",
          "code": "1.2.840.10065.1.12.1.1",
          "display": "Author's Signature"
        }
      ],
      "when": "2026-09-17T09:01:05+05:00",
      "who": {
        "reference": "PractitionerRole/example-prescriber-role",
        "display": "Family doctor"
      },
      "targetFormat": "application/fhir+json",
      "sigFormat": "application/jose",
      "data": "ZXhhbXBsZS1zaWduYXR1cmU="
    }
  ]
}
```

Imzo retseptning FHIR JSON ini (`targetFormat`) qamrab oladi va JSON Web Signature (`sigFormat` `application/jose`) hisoblanadi; `data` uni Base64 da saqlaydi. Imzo retseptning bitta versiyasiga tegishli: shifokor uni tahrirlab, qayta imzolaganda yangi Provenance yuboring.

API chaqiruvlari misollari ushbu sahifa pastidagi [Tez boshlash](#quick-start) bo'limida keltirilgan.
