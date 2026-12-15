> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Prescription Medication - Prescription integratsiyasining dorisi: retseptda buyurilgan reyestr mahsuloti, dorixona topshirgan partiya yoki hamshira dori yuboradigan bo'lim zaxirasi birligi. U [UZ Core Medication](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-medication.html) asosida tuzilgan. `code` - UZ Core XPN kodi, UZ Core da dori uchun XPN bo'lmasa WHO ATC kodi, dori shakli esa UZ Core dori shakli kodi. [Prescription MedicationRequest](StructureDefinition-prescription-medicationrequest.html) reyestr mahsulotiga, [Prescription MedicationDispense](StructureDefinition-prescription-medicationdispense.html) shu partiyaning barcha dori berishlari uchun umumiy bo'lgan topshirilgan partiyaning alohida Medication iga, [Prescription MedicationAdministration](StructureDefinition-prescription-medicationadministration.html) esa bo'lim zaxirasi birligiga murojaat qiladi. Dori ma'lumotlarining ushbu profilga qanday moslashishi [Dorini tanlash](prescription.html#choosing-the-medicine) bo'limida keltirilgan.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](https://dhp.uz/fhir/core/uz/must-support.html)) - hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir Prescription Medication quyidagilarga ega bo'lishi shart

Har bir dorida `code`, `status` va dori shakli (`doseForm`) bo'lishi shart. Manba tizimining dori identifikatori yuborilganda unda `use` `official`, qat'iy `system` va `value` bo'ladi.

#### Har bir Prescription Medication quyidagilarni qo'llab-quvvatlashi shart

- manba tizimining dori identifikatori va Farmatsevtika qo'mitasi reyestri identifikatori (`identifier`);
- dorining XPN yoki ATX kodi (`code`);
- status (`status`) va dori shakli (`doseForm`).

UZ Core Medication dan meros qolgan Must Support elementlari, masalan, kombinatsiyalangan mahsulot tarkibiy qismlari va partiya ham qo'llaniladi.

### JSON ni bosqichma-bosqich qurish

Quyidagi misollar eng kichik yaroqli doridan reyestr mahsuloti va topshirilgan partiyagacha boradi. To'liq namunaviy nusxalar - [reyestr mahsuloti](Medication-example-prescription-medication.html), [remburslanadigan mahsulot](Medication-example-prescription-reimbursement-medication.html), [topshirilgan partiya](Medication-example-prescription-medication-batch.html) va [bo'lim zaxirasi birligi](Medication-example-prescription-course-medication.html).

#### Eng kichik Prescription Medication

Profil `code`, `status` va `doseForm` ni talab qiladi, har bir resurs esa o'z profilini `meta.profile` da ko'rsatadi. Validatsiyadan o'tish uchun shu yetarli:

```json
{
  "resourceType": "Medication",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-medication"
    ]
  },
  "code": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inn-medication-name-cs",
        "code": "005325"
      }
    ]
  },
  "status": "active",
  "doseForm": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-doseform-cs",
        "code": "TAB101"
      }
    ]
  }
}
```

Kod - paratsetamol uchun UZ Core XPN kodi, `TAB101` esa tabletkalar uchun UZ Core dori shakli.

#### Reyestr mahsuloti

Shifokor retsept uchun tanlaydigan dori - Farmatsevtika qo'mitasi reyestri mahsuloti:

```json
{
  "resourceType": "Medication",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-medication"
    ],
    "source": "https://dhp.uz/fhir/source/dmed"
  },
  "language": "en",
  "identifier": [
    {
      "use": "official",
      "system": "https://dhp.uz/fhir/core/sid/prd/uz/dmed-medication",
      "value": "48210"
    },
    {
      "system": "https://uzpharminfo.uz/boxGroupId",
      "value": "102345"
    }
  ],
  "code": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inn-medication-name-cs",
        "code": "005325",
        "display": "paracetamol"
      }
    ]
  },
  "status": "active",
  "doseForm": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-doseform-cs",
        "code": "TAB101",
        "display": "tablets"
      }
    ]
  }
}
```

Birinchi identifikator - manba tizimidagi dori raqami, ikkinchisi - UZ Core da belgilangan reyestrdagi qadoqlar guruhi identifikatori. `meta.source` boshqa retsept resurslaridagi kabi manba tizimini ko'rsatadi. Nomlar ingliz tilida, shuning uchun resursda `language` `en` ga teng. Kombinatsiyalangan mahsulot `code` da ATX kodini, har bir tarkibiy qism esa `ingredient.item` da o'z XPN ini oladi.

#### Topshirilgan partiya

Dorixona topshirgan partiya - xuddi shu mahsulot ma'lumotlari va partiya bilan alohida Medication:

```json
{
  "resourceType": "Medication",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-medication"
    ],
    "source": "https://dhp.uz/fhir/source/dmed"
  },
  "language": "en",
  "identifier": [
    {
      "use": "official",
      "system": "https://dhp.uz/fhir/core/sid/prd/uz/dmed-medication",
      "value": "48210"
    },
    {
      "system": "https://uzpharminfo.uz/boxGroupId",
      "value": "102345"
    },
    {
      "system": "https://mobile-api.aslbelgisi.uz/gtin",
      "value": "09506000134352"
    }
  ],
  "code": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inn-medication-name-cs",
        "code": "005325",
        "display": "paracetamol"
      }
    ]
  },
  "status": "active",
  "doseForm": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-doseform-cs",
        "code": "TAB101",
        "display": "tablets"
      }
    ]
  },
  "batch": {
    "lotNumber": "PCM-0926",
    "expirationDate": "2028-08-31"
  }
}
```

Bitta partiyaning barcha dori berishlari bir xil Medication ga murojaat qiladi: yangisini yaratishdan oldin uni reyestr identifikatori va partiya raqami bo'yicha toping. Davolash kursida ishlatiladigan [bo'lim zaxirasi birligi](Medication-example-prescription-course-medication.html) ham xuddi shunday quriladi, faqat reyestr identifikatorlari o'rniga bo'lim zaxirasi identifikatori bilan.

API chaqiruvlari misollari ushbu sahifa pastidagi [Tez boshlash](#quick-start) bo'limida keltirilgan.
