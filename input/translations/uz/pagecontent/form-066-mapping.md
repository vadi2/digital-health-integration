<style>
/* Per-form mapping-table column widths (066: long UZ/RU phrases, codes carry display names). */
.col-12 table { table-layout: fixed; width: 100%; }
.col-12 th, .col-12 td { overflow-wrap: anywhere; word-break: break-word; vertical-align: top; }
.col-12 th:nth-child(1), .col-12 td:nth-child(1) { width: 23%; }
.col-12 th:nth-child(2), .col-12 td:nth-child(2) { width: 23%; }
.col-12 th:nth-child(3), .col-12 td:nth-child(3) { width: 18%; }
.col-12 th:nth-child(4), .col-12 td:nth-child(4) { width: 19%; }
.col-12 th:nth-child(5), .col-12 td:nth-child(5) { width: 17%; }
</style>

> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### 066-shakl - Statsionardan chiqqan bemorning statistik kartasi

Ushbu sahifada [066-shakl](forms-volume-03-diagnostics-laboratory.html) (Statsionardan chiqqan bemorning statistik kartasi) maydonlarining FHIR resurslari bilan moslashtirilishi tavsiflanadi.

---

### Umumiy ma'lumot

066-shakl statsionar shifoxona parvarishidan chiqarilgan bemorlarning ma'muriy va klinik ma'lumotlarini qayd etadi. Shakl ma'lumotlari [Form 066 Hospital Discharge Composition](StructureDefinition-form-066-hospital-discharge-composition.html) profiliga mos keluvchi FHIR hujjatiga birlashtirilgan bir nechta FHIR resurslari bilan moslashtiriladi. Imkoni bo'lgan joyda resurslar [UZ Core](https://dhp.uz/fhir/core/en/artifacts.html) profillariga mos keladi.

To'liq namunaviy nusxa uchun [066-shakl statsionardan chiqarish misoli](Bundle-example-form-066-hospital-discharge.html)ga qarang.

---

### Maydonlarni moslashtirish

Xuddi shu moslashtirishni [shakllar ko'rgichida](form-explorer.html?form=066) umumiy ko'rinish, ma'lumotlar jadvali, xarita va shakl ko'rinishida ham ko'rish mumkin.

### UZ-066 Statsionardan chiqqan bemorning statistik kartasi - FHIR bilan moslashtirish

---

### Shaxsiy ma'lumotlar

| UZ-066 | RU-066 | FHIR yo'li | Kod | Misol qiymati |
|--------|--------|------------|------|---------------|
| Muassasa kodi | Код учреждения | [Organization](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-organization.html).identifier[taxId] | `system` `https://dhp.uz/fhir/core/sid/org/uz/soliq`<br>`type` `TAX` | 201456781 |
| Muassasa nomi | Наименование учреждения | Organization.name | - | Toshkent shahar klinik shifoxonasi |
| Bemor tibbiy bayoni qayd raqami | Регистрационный номер медицинской карты | [Encounter](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-encounter.html).identifier | `system` `https://dhp.uz/fhir/core/sid/doc/uz/medical-record-number`: axborot tizimi bergan gospitalizatsiya identifikatori | 20612 |
| JShShIR | ПИНФЛ | [Patient](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-patient.html).identifier[nationalId].value | NI | 31234567890123 |
| Familiyasi | Фамилия | Patient.name.family | - | Tursunov |
| Ismi | Имя | Patient.name.given | - | Alisher |
| Otasining ismi | Отчество | Patient.name.given | - | Valiyevich |
| Tug'ilgan sanasi | Дата рождения | Patient.birthDate | - | 1990-04-12 |
| Jinsi | Пол | Patient.gender | AdministrativeGender | male |
| Fuqaroligi | Гражданство | Patient.extension[nationality] | Local code | Uzbekistan |
| ID yoki Pasport | ID или паспорт | Patient.identifier[passportLocal] | - | AC1234567 |
| Ijtimoiy holati | Социальное положение | [UZCoreSocioeconomicObservation](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-socioeconomic-observation.html).valueCodeableConcept | [Social Status](https://terminology.dhp.uz/fhir/core/ValueSet/social-status-vs) per [social status ConceptMap](ConceptMap-dmed-form-066-social-status-cm.html) | Unemployed |
| Imtiyoz toifasi mavjud | Наличие льготной категории | UZCoreSocioeconomicObservation.valueCodeableConcept | [Benefits](https://terminology.dhp.uz/fhir/core/ValueSet/benefits-vs) per [benefit category ConceptMap](ConceptMap-dmed-form-066-benefit-category-cm.html) | Medical staff |
| Telefon | Телефон | Patient.telecom[phone].value | - | +998901234567 |
| E-mail | E-mail | Patient.telecom[email].value | - | test@mail.com |
| Bemor biriktirilgan muassasa | Прикреплённое учреждение | Patient.managingOrganization | Organization | Yunusobod tuman oilaviy poliklinikasi |

---

### Yashash joyi haqida ma'lumot

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| QQR/Viloyatlar/Toshkent sh. | Республика/область/г. Ташкент | Patient.address.state | - | Toshkent |
| Tuman/Shahar | Район/город | Patient.address.district | - | Yunusobod |
| Mahalla | Махалля | Patient.address.city | - | 12-mavze |
| Ko'cha | Улица | Patient.address.line | - | Amir Temur ko‘chasi |
| Uy | Дом | Patient.address.line | - | 15 |
| Xonadon | Квартира | Patient.address.line | - | 24 |
| Pochta indeksi | Почтовый индекс | Patient.address.postalCode | - | 100017 |

---

### Yotqizish haqida ma'lumot

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Tezkor yordam ko'rsatildi | Экстренная помощь оказана | Observation.valueBoolean | LOINC `57276-8` "Emergent care utilized during assessment period [CMS Assessment]" | true |
| Yotqizish turi | Тип госпитализации | [Encounter](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-encounter.html).priority | [ActPriority](https://terminology.hl7.org/ValueSet-v3-ActPriority.html) or [Encounter Local Priority](https://dhp.uz/fhir/core/en/CodeSystem-encounter-local-priority-cs.html) per [medical care form ConceptMap](ConceptMap-dmed-form-066-medical-care-form-cm.html) | `EM` "Emergency" |
| Kasallik yoki jarohatlangandan so'ng necha soatda | Через сколько часов после заболевания/травмы | Observation.valueCodeableConcept | [Disease/Injury Delay](CodeSystem-disease-injury-delay-cs.html) per [urgency time ConceptMap](ConceptMap-dmed-form-066-urgency-time-cm.html) | Within first 6 hours |
| Tez tibbiy yordam mashinasida keldi | Доставлен скорой помощью | Observation.valueBoolean | LOINC `LP97912-7` "Ambulance transport" | true |
| Yo'llanma mavjud | Наличие направления | Observation.valueBoolean | LOINC `57133-1` "Referral note" | true |
| Yo'llagan muassasa | Направившее учреждение | Organization.name | Organization | Yunusobod tuman tibbiyot birlashmasi |
| Yo'llagan muassasa tashxisi | Диагноз направившего учреждения | [Condition](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-condition.html).code | ICD-10 | J18.9 |
| Ayni shu kasallik bilan shifoxonaga oxirgi 30 kun ichida qayta yotqizilgan | Повторная госпитализация в течение 30 дней | Observation.valueBoolean | LOINC `LP73229-4` "Readmission to the same hospital within 30D of surgical discharge" | false |

---

### Statsionarda yotish haqida ma'lumot

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Qabul bo'limi tashxisi | Диагноз при поступлении | Condition.code | ICD-10 | J18.9 |
| Yotqizilgan sanasi va vaqti | Дата и время госпитализации | Encounter.actualPeriod.start | - | 2026-01-05T10:00:00+05:00 |
| O'rin joy turi | Тип койки | Encounter.location.form | [Organizational Specialization](https://terminology.dhp.uz/fhir/core/ValueSet/organizational-specialization-vs) per [bed type ConceptMap](ConceptMap-dmed-form-066-bed-type-cm.html) | Therapy |
| Chiqarilgan sanasi va vaqti | Дата и время выписки | Encounter.actualPeriod.end | - | 2026-01-15T14:00:00+05:00 |
| Jami o'rin kunlar | Койко-дни | Observation.valueQuantity / Encounter.length | LOINC `78033-8` "Hospital stay duration" | 10 days |
| Shundan, reanimatsiyada | Из них, в реанимации | Observation.valueQuantity | LOINC `LP76050-1` "Intensive care unit" | 0 days |
| Chiqarilgan bo'lim | Отделение выписки | Organization.name | Local code | Therapeutic department |
| Shifoxonadan chiqarish holati | Исход госпитализации | Encounter.admission.dischargeDisposition | [Encounter Discharge Disposition](https://terminology.dhp.uz/fhir/core/ValueSet/encounter-discharge-disposition-vs) per [Form 003 treatment result ConceptMap](ConceptMap-dmed-form-003-result-treatment-discharge-disposition-cm.html) | Discharged |
| Bemor holati | Состояние пациента | Encounter.subjectStatus | [Encounter Subject Status](https://terminology.dhp.uz/fhir/core/ValueSet/encounter-subject-status-vs) per [treatment outcome ConceptMap](ConceptMap-dmed-form-066-treatment-outcome-cm.html) | Recovered |

---

### Yakuniy tashxis

Har bir tashxis [Diagnosis Role](CodeSystem-diagnosis-role-integration.html) kod tizimidan olingan `Condition.category` bilan belgilanadi va Composition'ning rolga mos quyi bo'limiga joylashtiriladi, shu sababli rol kiritish tartibiga bog'liq bo'lmagan holda saqlanadi - Asosiy → `main`, Raqobat → `competing`, Yondosh → `concomitant`, Fon → `background`, Asorat → `complication`.

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Asosiy tashxis | Основной диагноз | Condition.code | ICD-10 | J18.9 |
| Raqobat tashxis | Конкурирующий диагноз | Condition.code | ICD-10 | J44.9 |
| Yondosh tashxis | Сопутствующий диагноз | Condition.code | ICD-10 | I10 |
| Fon tashxis | Фоновый диагноз | Condition.code | ICD-10 | E11.9 |
| Asorat | Осложнение | Condition.code | ICD-10 | J96.0 |

---

### Patologoanatomik tashxis

O'lim sabablari xuddi shu tarzda (`Condition.category`, [Diagnosis Role](CodeSystem-diagnosis-role-integration.html)) rollar bo'yicha quyi bo'limlarda belgilanadi - O'limning bevosita sababi → `immediate-cause-of-death`, uni keltirib chiqargan kasallik → `underlying-cause-of-death`, Asosiy kasallik → `main-disease-death`, Boshqa muhim kasalliklar → `other-significant-death`.

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| O'limga olib kelgan bevosita sabab | Непосредственная причина смерти | Condition.code | ICD-10 | R99 |
| O'lim sababini bevosita chaqiruvchi kasallik | Заболевание, вызвавшее непосредственную причину смерти | Condition.code | ICD-10 | R99 |
| Asosiy kasallik | Основное заболевание | Condition.code | ICD-10 | R99 |
| Boshqa muhim kasalliklar | Другие значимые заболевания | Condition.code | ICD-10 | R99 |

---

### Jarrohlik amaliyotlari

Operatsiya kodi - `Procedure.code` ichida `http://id.who.int/icd/release/11/ichi` tizimi bilan uzatiladigan ICHI o'zak kodi (Target.Action.Means). Uni [ICHI Codes Accepted by DMED](https://terminology.dhp.uz/fhir/integrations/ValueSet/dmed-ichi-vs) dan tanlang - DMED shu kodlarni qabul qiladi. Bu kodlarning ba'zilari ICHI da nofaol va faqat DMED da mavjud yozuvlar validatsiyadan o'tishi uchun qoldirilgan - yangi operatsiyani faol kod bilan kodlang. 066-shakldan tashqari qayd etilgan protsedura [ICHI Codes](https://terminology.dhp.uz/fhir/core/ValueSet/ichi-vs) dan kodlanadi.

Har bir operatsiya alohida Procedure sifatida uzatiladi: gospitalizatsiya davomidagi asosiy operatsiya `Procedure.category[priority]` `1` "the primary procedure", har bir yondosh operatsiya esa [Procedure priority](ValueSet-procedure-priority-vs.html) dan `2` "for ranked secondary procedures" bilan uzatiladi.

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Sana va vaqti | Дата и время операции | [Procedure](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-procedure.html).occurrenceDateTime | - | 2026-01-08T11:30:00+05:00 |
| Kod (ICHI) | Код операции | Procedure.code | [ICHI Codes Accepted by DMED](https://terminology.dhp.uz/fhir/integrations/ValueSet/dmed-ichi-vs) | JBB.AE.AD |
| Asosiy | Основная операция | Procedure.category[priority] | [Procedure priority](ValueSet-procedure-priority-vs.html): asosiy operatsiya uchun `1` "the primary procedure", yondosh operatsiya uchun `2` "for ranked secondary procedures" | `1` "the primary procedure" |
| Nomi | Наименование операции | Procedure.code.text | - | Bronchoscopy |
| Shifokor | Врач | Procedure.performer.actor | [Practitioner](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-practitioner.html) | Rasulov B.B. |

---

### Laboratoriya natijalari

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| OITS | ВИЧ/СПИД | Observation.valueCodeableConcept | LOINC `56888-1` "HIV 1+2 Ab+HIV1 p24 Ag [Presence] in Serum or Plasma by Immunoassay" | Negative |
| RW | RW / сифилис | Observation.valueCodeableConcept | LOINC `47236-5` "Treponema pallidum IgG+IgM Ab [Presence] in Serum or Plasma by Immunoassay" | Negative |
| Gepatit B | Гепатит B | Observation.valueCodeableConcept | LOINC `5196-1` "Hepatitis B virus surface Ag [Presence] in Serum or Plasma by Immunoassay" | Negative |
| Gepatit C | Гепатит C | Observation.valueCodeableConcept | LOINC `13955-0` "Hepatitis C virus Ab [Presence] in Serum or Plasma by Immunoassay" | Negative |

---

### To'lov haqida ma'lumot

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| To'lov turi | Тип оплаты | Coverage.type | [Coverage Type](https://terminology.dhp.uz/fhir/core/ValueSet/coverage-type-vs) per [payment type ConceptMap](ConceptMap-dmed-form-066-payment-type-cm.html) | State Health Insurance treated case |

---

### Yangi tug'ilgan chaqaloq haqida ma'lumot

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Vazni | Вес | Observation.valueQuantity | LOINC `8339-4` "Birth weight Measured" | 3200 g |
| Bo'yi | Рост | Observation.valueQuantity | LOINC `89269-5` "Body height Measured --at birth" | 51 cm |
| Onasining JShShIRi | ПИНФЛ матери | [RelatedPerson](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-relatedperson.html).identifier[nationalId] | NI | 39876543210987 |

---

### Sil kasalligining dorilarga sezgirligi

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| O'pka silida doriga sezgirlik | Чувствительность туберкулёза к препаратам | Observation.valueCodeableConcept | LOINC `18769-0` "Microbial susceptibility tests Set" per [tuberculosis resistance ConceptMap](ConceptMap-dmed-form-066-tuberculosis-resistance-cm.html) | Drug-sensitive |

---

### Vaqtinchalik mehnatga layoqatsizlik

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Ochilgan sana | Дата открытия | Observation.effectivePeriod.start | LOINC `105583-9` "Worker Sick leave form" | 2026-01-05 |
| Berkitilgan sana | Дата закрытия | Observation.effectivePeriod.end | LOINC `105583-9` "Worker Sick leave form" | 2026-01-15 |

---

### Mas'ul shaxslar

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Davolovchi shifokor | Лечащий врач | [PractitionerRole](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-practitioner-role.html).practitioner | Local code | Rasulov B.B. |
| Bo'lim boshlig'i | Заведующий отделением | PractitionerRole.practitioner | Local code | Qodirov A.A. |
| Katta hamshira | Старшая медсестра | PractitionerRole.practitioner | Local code | Karimova D.D. |

---

### Bundle tuzilishi

066-shakl hujjati [Form066HospitalDischargeComposition](StructureDefinition-form-066-hospital-discharge-composition.html) Composition'ini o'z ichiga olgan FHIR Bundle sifatida tuzilgan:

```
Bundle (hujjat)
├── Composition (Form066HospitalDischargeComposition)
├── Patient (bemorning demografik ma'lumotlari)
├── Encounter (statsionarga yotqizish va chiqarish)
├── Organization[] (shifoxona, bo'limlar, yo'llagan muassasa)
├── Practitioner[] (davolovchi va operatsiya qiluvchi shifokorlar)
├── PractitionerRole[] (mas'ul shaxslar: shifokor, bo'lim boshlig'i, hamshira)
├── Condition[] (yotqizishdagi, yakuniy va patologoanatomik tashxislar)
├── Observation[] (klinik va ma'muriy o'lchovlar, laboratoriya natijalari)
├── Procedure[] (jarrohlik amaliyotlari)
├── Coverage (to'lov turi)
├── RelatedPerson (yangi tug'ilgan chaqaloqning onasi)
└── Provenance (yozuv muallifligi va kelib chiqishi)
```

### Misol

To'liq FHIR hujjati misoli uchun [066-shakl statsionardan chiqarish misoli](Bundle-example-form-066-hospital-discharge.html)ga qarang.