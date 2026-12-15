<style>
/* Moslashtirish jadvali ustunlari kengligi (096: Composition'ning har bir bo'limi uchun bitta jadval). */
.col-12 table { table-layout: fixed; width: 100%; }
.col-12 th, .col-12 td { overflow-wrap: anywhere; word-break: break-word; vertical-align: top; }
.col-12 th:nth-child(1), .col-12 td:nth-child(1) { width: 18%; }
.col-12 th:nth-child(2), .col-12 td:nth-child(2) { width: 18%; }
.col-12 th:nth-child(3), .col-12 td:nth-child(3) { width: 20%; }
.col-12 th:nth-child(4), .col-12 td:nth-child(4) { width: 26%; }
.col-12 th:nth-child(5), .col-12 td:nth-child(5) { width: 18%; }
</style>

### 096-shakl - Tug'ruq tibbiy kartasi

Ushbu sahifada [096-shakl](forms-volume-01-inpatient.html) (Tug'ruq tibbiy kartasi) maydonlarining FHIR resurslari bilan moslashtirilishi tavsiflanadi.

---

### Umumiy ma'lumot

096-shakl - ayolning tug'ruqxonada bo'lishi haqidagi tibbiy yozuv: qabul, anamnez, ko'rik, tug'ruqning kechishi, har bir chaqaloq, tug'ruqdan keyingi davr, tayinlovlar va imzolar. Shakl ma'lumotlari [Form 096 Maternity Medical Record Composition](StructureDefinition-form-096-maternity-medical-record-composition.html) profiliga mos keluvchi FHIR hujjatiga birlashtirilgan bir nechta FHIR resurslariga moslashtiriladi. Imkon bo'lgan joyda resurslar [UZ Core](https://dhp.uz/fhir/core/en/artifacts.html) profillariga mos keladi.

Composition'ning 13 ta bo'limining har biri o'z `section.code`iga ega va shaklning shu qismiga tegishli resurslarni sanab o'tadi. Barcha bo'limlar ixtiyoriy: bo'lim faqat shaklda u uchun ma'lumot bo'lganda yuboriladi.

Har bir maydon o'z `code`iga ega alohida Observation sifatida yuboriladi. 111-shakl bilan umumiy maydon 111-shakl kodidan foydalanadi, shuning uchun bitta fakt ikkala shaklda bir xil kodlanadi. Homila haqidagi ma'lumotlar har bir homila uchun alohida yuboriladi va `Observation.focus` shu homiladan tug'ilgan chaqaloq paneliga havola qiladi; manba barcha homilalar uchun bitta ko'rikni saqlasa, `focus`ida shu tug'ruqdagi barcha chaqaloq panellari sanalgan bitta Observation yuboriladi (4-bo'lim). Har bir bolaning o'z ma'lumotlari uning paneliga a'zo (6-bo'lim); panelning `subject`i bolaning o'z Patient'i.

To'liq namunaviy nusxa uchun [096-shakl tug'ruq tibbiy kartasi misoli](Bundle-example-form-096-maternity-medical-record.html)ga qarang: egizaklarning tabiiy yo'l bilan tug'ilishi.

---

### Maydonlarni moslashtirish

Xuddi shu moslashtirishni [shakllar ko'rgichida](form-explorer.html?form=096) umumiy ko'rinish, ma'lumotlar jadvali, xarita va shakl ko'rinishida ham ko'rish mumkin.

### 096-shakl Tug'ruq tibbiy kartasi - FHIR bilan moslashtirish

---

### Hujjat ma'lumotlari

| UZ | RU | FHIR yo'li | Kod | Misol qiymati |
|----|----|------------|------|---------------|
| Hujjat versiyasi UUID | Идентификатор версии документа | Bundle.identifier | `urn:ietf:rfc:3986` | urn:uuid:09600000-1111-2222-3333-444444444444 |
| Hujjat UUID | Идентификатор документа | Composition.identifier | `urn:ietf:rfc:3986` | urn:uuid:5f0a9c3e-8b1d-4c6e-9a27-0960a1b2c3d4 |
| Shakl raqami | Номер формы | Composition.identifier | `https://dhp.uz/fhir/core/sid/doc/uz/form-number` | 096 |
| Hujjat holati | Статус документа | Composition.status | `final`, karta chiqarishda yopilgach va har bir tirik tug'ilgan chaqaloq JShShIRga ega identifikatsiya qilingan bemorga bog'langach yuboriladi, 097-shakldagi kabi; avval yuborilgan hujjatning keyingi tahriri `amended` | final |
| Hujjat turi | Тип документа | Composition.type | [Composition Type](https://terminology.dhp.uz/fhir/core/ValueSet/composition-type-vs) `emdoc-0010-0016` "Maternity (delivery) medical record" | - |
| Hujjat kategoriyasi | Категория документа | Composition.category | [Composition Category](https://terminology.dhp.uz/fhir/core/ValueSet/composition-category-vs) `Comp-001-0001` "Medical record" va [Document Category](CodeSystem-document-category-cs.html) `form-096` "Birth medical record" | - |
| Bemor | Пациентка | Composition.subject | [Patient](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-patient.html) | Karimova Dilnoza Akmalovna |
| Kasallik tarixi | История болезни | Composition.encounter | [Encounter](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-encounter.html) | 20676 |
| Hujjat sanasi | Дата документа | Composition.date | - | 2026-08-18T15:30:00+05:00 |
| Shifokor va akusherka | Врач и акушерка | Composition.author | [PractitionerRole](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-practitioner-role.html), lavozimi noma'lum bo'lsa [Practitioner](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-practitioner.html) | Rasulova M.B., Tursunova N.S. |
| Hujjat egasi | Организация-хранитель документа | Composition.custodian | [Organization](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-organization.html) | Toshkent City Perinatal Center |
| Muassasa STIR | ИНН учреждения | Organization.identifier[taxId] | `https://dhp.uz/fhir/core/sid/org/uz/soliq`, type `TAX` | 201234567 |
| Hujjat sarlavhasi | Заголовок документа | Composition.title | - | Form 096 - Maternity Medical Record |

---

### 1. Hujjat ma'lumotlari, qabul va chiqarish

Bo'lim kodi: LOINC `LP74442-2` "Admission Information".

| UZ | RU | FHIR yo'li | Kod | Misol qiymati |
|----|----|------------|------|---------------|
| Tibbiy karta raqami | Номер медкарты пациентки | Patient.identifier[healthCardId] | `system` `https://dhp.uz/fhir/core/sid/pid/uz/hc`<br>`type` `HC` | HC-096-2026-000123 |
| JShShIR | ПИНФЛ | Patient.identifier[nationalId] | `system` `https://dhp.uz/fhir/core/sid/pid/uz/ni`<br>`type` `NI` | 31234567890123 |
| Bemor F.I.Sh. | ФИО пациентки | Patient.name | - | Karimova Dilnoza Akmalovna |
| Tug'ilgan sana | Дата рождения | Patient.birthDate | - | 1994-05-14 |
| Millati | Национальность | Patient.extension[nationality] | [UZ Core Nationality](https://dhp.uz/fhir/core/en/CodeSystem-nationality-cs.html) | O'zbek (`44`) |
| Oilaviy holati | Семейное положение | Patient.maritalStatus | [UZ Core Marital Status](https://dhp.uz/fhir/core/en/ValueSet-marital-status-vs.html) | Married (`M`) |
| Yashash manzili | Адрес проживания | Patient.address | - | Chilonzor-12, 15-uy, 24-xonadon |
| Telefon | Телефон | Patient.telecom | - | +998901234567 |
| Kasallik tarixi raqami | Номер истории болезни | Encounter.identifier | `system` `https://dhp.uz/fhir/core/sid/doc/uz/medical-record-number`: axborot tizimi bergan gospitalizatsiya identifikatori | 20676 |
| Qabul qilingan sana va vaqt | Дата и время поступления | Encounter.actualPeriod.start | - | 2026-08-16T08:20:00+05:00 |
| Chiqarilgan sana va vaqt | Дата и время выписки | Encounter.actualPeriod.end | - | 2026-08-18T15:00:00+05:00 |
| O'tkazilgan kunlar | Проведено койко-дней | Encounter.length | UCUM `d` | 2.28 d |
| Palata | Палата | Encounter.location.location → [Location](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-location.html).identifier[unit] | [UZ Core Location Kinds](https://dhp.uz/fhir/core/en/CodeSystem-location-kinds-cs.html) `Ward` | 12 |
| Bo'lim | Отделение | Encounter.location.location → [Location](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-location.html) | [UZ Core Location Kinds](https://dhp.uz/fhir/core/en/CodeSystem-location-kinds-cs.html) `Branch` | Fiziologik tug'ruq bo'limi |
| Yo'llagan muassasa | Направившая организация | Encounter.admission.origin → Organization | Organization | Chilonzor District Polyclinic No. 5 |
| Gospitalizatsiya natijasi | Исход госпитализации | Encounter.admission.dischargeDisposition | [Form 096 Hospitalization Outcome](ValueSet-form-096-hospitalization-outcome-vs.html) | Discharged (`mserv-0004-00004`) |
| Chiqarish yoki o'tkazishdagi ahvoli | Состояние при выписке или переводе | Observation.valueCodeableConcept; effectiveDateTime | `code` [Form111 Clinical Assessment Observation Code](ValueSet-form111-assessment-observation-code-vs.html) `chr-0005-00003` "General condition"<br>`value` [Satisfactory Status](ValueSet-satisfactory-status-vs.html); `effectiveDateTime` = chiqarish yoki o'tkazish vaqti | Satisfactory (`162669003`), 2026-08-18T15:00:00+05:00 |
| Chiqarishdagi tashxis | Диагноз при неудовлетворительном состоянии | Condition.code; Condition.category | `code` ICD-10<br>`category` [Diagnosis Role](CodeSystem-diagnosis-role-integration.html) `discharge`, faqat chiqarish yoki o'tkazishdagi ahvoli qoniqarsiz bo'lganda | - |
| O'tkazilgan muassasa | Учреждение перевода | Encounter.admission.destination → Organization | Organization | - |
| Onaning o'limi | Смерть матери | Encounter.admission.dischargeDisposition; Condition.onsetDateTime | `dischargeDisposition` `exp` "Expired"; vafot vaqti - quyidagi vafot davri Condition'ining `onsetDateTime`ida. Vafot faqat hujjatda qayd etiladi: Patient yangilanmaydi va `deceased[x]`ni o'z ichiga olmaydi | 2026-08-17T03:10:00+05:00 |
| Ona o'limining davri | Период смерти матери | Condition.code | [Maternal Death Timing](ValueSet-maternal-death-timing-vs.html) | - |
| Qon guruhi | Группа крови | Observation.valueCodeableConcept | `code` LOINC `883-9` "ABO group [Type] in Blood"<br>`value` [Blood Group](https://terminology.dhp.uz/fhir/core/ValueSet/blood-group-vs) | A (II) (`112144000`) |
| Rezus omil | Резус-фактор | Observation.valueCodeableConcept | `code` LOINC `10331-7` "Rh [Type] in Blood"<br>`value` [Blood Rh](https://terminology.dhp.uz/fhir/core/ValueSet/blood-rh-vs) | Rh positive (`165747007`) |
| Gemoglobin | Гемоглобин | Observation.valueQuantity | [Admission Laboratory Test Codes](ValueSet-maternal-laboratory-and-blood-code-vs.html) LOINC `718-7` "Hemoglobin [Mass/volume] in Blood" | 112 g/L |
| Antitelolar | Антитела | Observation.valueCodeableConcept | `code` [Admission Laboratory Test Codes](ValueSet-maternal-laboratory-and-blood-code-vs.html) LOINC `890-4` "Blood group antibody screen [Presence] in Serum or Plasma"<br>`value` [Positive / Negative Result](ValueSet-positive-negative-result-vs.html), yoki natija qiymatlar to'plamiga mos kelmaydigan erkin matn bo'lsa (masalan, `manfiy`, son), `valueString` | Negative (`260385009`) |
| RW | RW | Observation.valueCodeableConcept | `code` LOINC `22461-8` "Reagin Ab [Presence] in Serum", 111-shakldagi kabi<br>`value` [Positive / Negative Result](ValueSet-positive-negative-result-vs.html), yoki natija qiymatlar to'plamiga mos kelmaydigan erkin matn bo'lsa (masalan, `manfiy`, son), `valueString` | Negative (`260385009`) |
| Gonokokk | Гонококк | Observation.valueCodeableConcept | `code` [Analysis Test Code](ValueSet-form111-analysis-test-code-vs.html) `chr-0001-00001` "Gonococcus test", 111-shakldagi kabi<br>`value` [Positive / Negative Result](ValueSet-positive-negative-result-vs.html), yoki natija qiymatlar to'plamiga mos kelmaydigan erkin matn bo'lsa (masalan, `manfiy`, son), `valueString` | Negative (`260385009`) |
| Umumiy qon tahlili | Общий анализ крови | Observation.valueString, yoki ko'rsatkichlar alohida berilsa Observation.hasMember | `code` [Admission Laboratory Test Codes](ValueSet-maternal-laboratory-and-blood-code-vs.html) LOINC `58410-2` "CBC panel - Blood by Automated count" | Hb 112 g/L |
| HBsAg I, II | HBsAg I, II | Observation.valueCodeableConcept | `code` LOINC `5195-3` "Hepatitis B virus surface Ag [Presence] in Serum", 111-shakldagi kabi<br>`value` [Positive / Negative Result](ValueSet-positive-negative-result-vs.html), yoki natija qiymatlar to'plamiga mos kelmaydigan erkin matn bo'lsa (masalan, `manfiy`, son), `valueString` | Negative (`260385009`) |
| Toksoplazmoz | Токсоплазмоз | Observation.valueCodeableConcept | `code` LOINC `22577-1` "Toxoplasma gondii Ab [Presence] in Serum", 111-shakldagi kabi<br>`value` [Positive / Negative Result](ValueSet-positive-negative-result-vs.html), yoki natija qiymatlar to'plamiga mos kelmaydigan erkin matn bo'lsa (masalan, `manfiy`, son), `valueString` | Negative (`260385009`) |
| Siydik tahlili | Анализ мочи | Observation.valueString | `code` LOINC `24356-8` "Urinalysis complete panel - Urine", 111-shakldagi kabi | Siydik tahlili: me'yor |
| Surtma | Мазок | Observation.valueString | `code` LOINC `14361-0` "Microscopic observation [Identifier] in Vaginal fluid by Gram stain", 111-shakldagi kabi | Flora: rods, leukocytes 4-6 |
| Najas tahlili | Анализ кала | Observation.valueCodeableConcept | `code` LOINC `10704-5` "Ova and parasites identified in Stool by Light microscopy", 111-shakldagi kabi<br>`value` [Positive / Negative Result](ValueSet-positive-negative-result-vs.html), yoki natija qiymatlar to'plamiga mos kelmaydigan erkin matn bo'lsa (masalan, `manfiy`, son), `valueString` | Negative (`260385009`) |
| OIV | ОИВ (ВИЧ 1+2) | Observation.valueCodeableConcept | `code` LOINC `7918-6` "HIV 1+2 Ab [Presence] in Serum", 111-shakldagi kabi<br>`value` [Positive / Negative Result](ValueSet-positive-negative-result-vs.html), yoki natija qiymatlar to'plamiga mos kelmaydigan erkin matn bo'lsa (masalan, `manfiy`, son), `valueString` | Negative (`260385009`) |
| OIV-1 | ВИЧ-1 | Observation.valueCodeableConcept | `code` LOINC `7917-8` "HIV 1 Ab [Presence] in Serum"<br>`value` [Positive / Negative Result](ValueSet-positive-negative-result-vs.html), yoki natija qiymatlar to'plamiga mos kelmaydigan erkin matn bo'lsa (masalan, `manfiy`, son), `valueString` | Negative (`260385009`) |
| OIV-2 | ВИЧ-2 | Observation.valueCodeableConcept | `code` LOINC `30361-0` "HIV 2 Ab [Presence] in Serum or Plasma by Immunoassay"<br>`value` [Positive / Negative Result](ValueSet-positive-negative-result-vs.html), yoki natija qiymatlar to'plamiga mos kelmaydigan erkin matn bo'lsa (masalan, `manfiy`, son), `valueString` | Negative (`260385009`) |
| OIV ekspress-test | ВИЧ экспресс-тест | Observation.valueCodeableConcept | `code` LOINC `80387-4` "HIV 1+2 Ab [Presence] in Serum, Plasma or Blood by Rapid immunoassay"<br>`value` [Positive / Negative Result](ValueSet-positive-negative-result-vs.html), yoki natija qiymatlar to'plamiga mos kelmaydigan erkin matn bo'lsa (masalan, `manfiy`, son), `valueString` | Negative (`260385009`) |
| Boshqa tahlil | Другой анализ | Observation.valueString | Boshqa har qanday tahlil: `chr-0001-00006` "Other analysis", natija `valueString` da | Siydik tahlili: me'yor |
| Homiladorlikdagi ko'riklar soni | Количество осмотров во время беременности | Observation.valueInteger | [Medical and Obstetric History Codes](ValueSet-pregnancy-obstetric-history-code-vs.html) LOINC `68493-6` "Prenatal visits for this pregnancy #" | 6 |
| Homiladorlik davrida kuzatilgan | Наблюдалась во время беременности | Observation.valueBoolean | `code` [Medical and Obstetric History Codes](ValueSet-pregnancy-obstetric-history-code-vs.html) LOINC `75204-8` "Prenatal care indicator [CDC.CS]" | true |
| Qabul tashxisi | Диагноз при поступлении | Condition.code; Condition.category | `code` ICD-10<br>`category` [Diagnosis Role](CodeSystem-diagnosis-role-integration.html) `admission` | Twin pregnancy (`O30.0`) |
| Klinik tashxis | Клинический диагноз | Condition.code | ICD-10 | Twin pregnancy (`O30.0`) |
| Yondosh tashxis | Сопутствующий диагноз | Condition.code; Condition.category | `code` ICD-10<br>`category` [Diagnosis Role](CodeSystem-diagnosis-role-integration.html) `concomitant` | - |
| Yakuniy tashxis | Заключительный диагноз | Condition.code; Condition.category | `code` ICD-10<br>`category` [Diagnosis Role](CodeSystem-diagnosis-role-integration.html) `main` | Multiple delivery, all spontaneous (`O84.0`) |
| Tug'ruqdagi asoratlar | Осложнения родов | Condition.code; Condition.category | `code` ICD-10<br>`category` [Diagnosis Role](CodeSystem-diagnosis-role-integration.html) `complication` | First degree perineal laceration during delivery (`O70.0`) |
| Tug'ruqdan keyingi asoratlar | Послеродовые осложнения | Condition.code; Condition.category | `code` ICD-10<br>`category` [Diagnosis Role](CodeSystem-diagnosis-role-integration.html) `complication` | Disruption of perineal obstetric wound (`O90.1`) |
| Operatsiya | Операция | [Procedure](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-procedure.html).code; occurrenceDateTime; performer.actor | ICHI [ICHI Codes Accepted by DMED](ValueSet-dmed-ichi-vs.html) dan, [066-shakl](form-066-mapping.html)dagi kabi; `procedure-code-vs` SNOMED CT ga ham ruxsat beradi | Epiziotomiya, 2026-08-16T12:15:00+05:00 |
| Allergiya | Аллергия | [AllergyIntolerance](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-allergy-intolerance.html).code | Kod bo'lsa SNOMED CT; aks holda dori nomi yoki XPN bilan `code.text`; `716186003` "No known allergy" faqat shaklda shunday ko'rsatilgan bo'lsa | No known allergy (`716186003`) |

---

### 2. Umumiy va akusherlik anamnezi

Bo'lim kodi: LOINC `11329-0` "History general Narrative - Reported".

Misoldagi ikki avvalgi homiladorlikning har biri uchun natija, tug'ruq muddati va chaqaloq vazni tug'ruq yili sanasi bilan yuboriladi.

| UZ | RU | FHIR yo'li | Kod | Misol qiymati |
|----|----|------------|------|---------------|
| Turmush o'rtog'i | Супруг | [RelatedPerson](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-relatedperson.html).name; identifier[nationalId] | - | Karimov Jamshid Anvarovich |
| Turmush o'rtog'ining sog'lig'i | Здоровье супруга | Observation.valueString (`focus` = RelatedPerson) | [Medical and Obstetric History Codes](ValueSet-pregnancy-obstetric-history-code-vs.html) SNOMED `720372000` "Health status of spouse" | Healthy; no relevant hereditary disease reported. |
| Ish joyi | Место работы | Observation.valueString | LOINC `80427-8` "Employer name [Identifier]", 111-shakldagi kabi | Tashkent City School No. 42 |
| Kasbi va lavozimi | Профессия и должность | [UZCoreSocioeconomicObservation](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-socioeconomic-observation.html).valueCodeableConcept | `code` SNOMED `14679004` "Occupation", 111-shakldagi kabi<br>`value` [UZ Core Position and Profession](https://dhp.uz/fhir/core/en/ValueSet-position-and-profession-vs.html) | O'qituvchi (`2330.9`) |
| Xayz ko'rish necha yoshdan boshlangan | Возраст начала менструаций | Observation.valueQuantity | LOINC `42798-9` "Age at menarche" | 13 a |
| Jinsiy hayoti necha yoshdan boshlangan | Возраст начала половой жизни | Observation.valueQuantity | SNOMED `228456002` "Age became sexually active", 111-shakldagi kabi | 20 a |
| Avvalgi homiladorliklar soni | Количество предыдущих беременностей | Observation.valueInteger | SNOMED `246211005` "Number of previous pregnancies" | 2 |
| Abortlar soni | Количество абортов | Observation.valueInteger | LOINC `11612-9` "[#] Abortions" | 0 |
| Homiladorlik muddati | Срок беременности | Observation.valueQuantity | [Medical and Obstetric History Codes](ValueSet-pregnancy-obstetric-history-code-vs.html) LOINC `18185-9` "Gestational age", 111-shakldagi kabi | 39 wk |
| Avvalgi homiladorlik natijasi | Исход предыдущей беременности | Observation.valueCodeableConcept | `code` LOINC `63893-2` "Outcome of pregnancy"<br>`value` [Previous Pregnancy Outcome](ValueSet-form111-previous-pregnancy-outcome-vs.html), 111-shakldagi kabi | Birth (`3950001`) |
| Tug'ruq turi (muddati bo'yicha) | Вид родов (по сроку) | Observation.valueCodeableConcept | `code` [Form111 General Observation Code](ValueSet-form111-general-observation-code-vs.html) `chr-0035-00015` "Type of delivery (by term)"<br>`value` [Previous Delivery Term](ValueSet-form111-previous-delivery-term-vs.html), 111-shakldagi kabi | Term birth of newborn (`21243004`) |
| Avvalgi chaqaloqlar vazni | Вес предыдущих новорождённых | Observation.valueQuantity | LOINC `8339-4` "Birth weight Measured", 111-shakldagi kabi | 3200 g, 3400 g |
| Boshdan o'tkazgan kasalliklari | Перенесённые заболевания | [Condition](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-condition.html).code | ICD-10 | Iron deficiency anaemia, unspecified (`D50.9`) |
| Ginekologik kasalliklari | Гинекологические заболевания | Condition.code; note | ICD-10 | Acute vaginitis (`N76.0`), treated in 2023 |
| Avvalgi homiladorliklarning o'ziga xosligi | Особенности предыдущих беременностей | Observation.valueString | [Medical and Obstetric History Codes](ValueSet-pregnancy-obstetric-history-code-vs.html) `chr-0035-00016` "Characteristics of previous pregnancies", 111-shakldagi kabi | Two previous term births; no prior operative delivery. |
| Epidemiologik anamnez | Эпидемиологический анамнез | Observation.valueString | [Medical and Obstetric History Codes](ValueSet-pregnancy-obstetric-history-code-vs.html) `chr-0035-00031` "Epidemiological history" | No recent infectious exposure or travel risk reported. |

---

### 3. Ushbu homiladorlikning kechishi va umumiy ko'rik

Bo'lim kodi: LOINC `65869-0` "Pregnancy complication".

Arterial qon bosimi 111-shakldagi kabi FHIR [vital-signs shabloni](https://hl7.org/fhir/R5/bp.html) bo'yicha yuboriladi: LOINC `85354-9`, sistolik `8480-6` va diastolik `8462-4` komponentlari `mm[Hg]` da, har bir qo'l uchun `bodySite` bilan bitta Observation.

| UZ | RU | FHIR yo'li | Kod | Misol qiymati |
|----|----|------------|------|---------------|
| Homiladorlikning kechishi va asoratlari | Течение и осложнения беременности | Observation.valueString | [Maternal and Fetal Examination Codes](ValueSet-maternal-examination-observation-code-vs.html) `chr-0005-00008` "Course of pregnancy and patronage follow-up data", 111-shakldagi kabi | Dichorionic diamniotic twin pregnancy; mild iron-deficiency anaemia. |
| Qabul qilingandagi ahvoli | Состояние при поступлении | Observation.valueString | LOINC `10210-3` "Physical findings of General status Narrative" | Stable, regular contractions, membranes intact. |
| Umumiy ahvoli | Общее состояние | Observation.valueCodeableConcept | `code` [Maternal and Fetal Examination Codes](ValueSet-maternal-examination-observation-code-vs.html) `chr-0005-00003` "General condition", 111-shakldagi kabi<br>`value` [Satisfactory Status](ValueSet-satisfactory-status-vs.html) | Satisfactory (`162669003`) |
| Yurak | Сердце | Observation.valueString | LOINC `8702-3` "Physical findings of Heart" | Regular rhythm, no murmur. |
| Puls | Пульс | Observation.valueQuantity | LOINC `8867-4` "Heart rate" | 82 /min |
| Arterial qon bosimi (o'ng qo'l) | Артериальное давление (правая рука) | Observation.component.valueQuantity; bodySite | `code` LOINC `85354-9` "Blood pressure panel with all children optional"<br>`component` LOINC `8480-6` "Systolic blood pressure", `8462-4` "Diastolic blood pressure"<br>`bodySite` SNOMED `368209003` "Right upper arm structure" | 118/76 mm[Hg] |
| Arterial qon bosimi (chap qo'l) | Артериальное давление (левая рука) | Observation.component.valueQuantity; bodySite | `code` LOINC `85354-9`<br>`bodySite` SNOMED `368208006` "Left upper arm structure" | 116/74 mm[Hg] |
| Nafas olish tizimi | Органы дыхания | Observation.valueString | LOINC `11412-4` "Physical findings of Respiratory system Narrative" | Breath sounds vesicular, no added sounds. |
| Hazm qilish tizimi | Органы пищеварения | Observation.valueString | LOINC `11399-3` "Physical findings of Gastrointestinal system Narrative" | Abdomen appropriate for gestation; no gastrointestinal complaint. |
| Siydik-tanosil tizimi | Мочеполовая система | Observation.valueString | faqat `code.text`, hozircha kod yo'q | No dysuria; renal angles non-tender. |
| Siydik tsentrifugati | Центрифугат мочи | Observation.valueString | [Analysis Test Code](ValueSet-form111-analysis-test-code-vs.html) `chr-0001-00006` "Other analysis", 111-shakldagi kabi | No clinically significant sediment abnormality. |

---

### 4. Akusherlik ko'rigi va homilani baholash

Bo'lim kodi: SNOMED `163497009` "Obstetric examination".

Chanoq o'lchovlari 111-shakl kodlari bilan, har bir o'lcham uchun alohida komponentga ega bitta Observation. Manba har bir homilani alohida yuritsa, homila qatorlari har bir homila uchun shu chaqaloq paneliga (6-bo'lim) `focus` bilan yuboriladi, ikki homilali misoldagi kabi. Manbada butun homiladorlik uchun bitta ko'rik bo'lsa, har bir qator bitta Observation, uning `focus`ida shu tug'ruqdagi barcha chaqaloqlarning panellari sanaladi; chaqaloqlar hali yozilmagan bo'lsa, `focus` yuborilmaydi. Homilaning oldinda keluvchi qismi [Fetal Presentation](ValueSet-fetal-presentation-vs.html) kodlari bilan yuboriladi; ko'ndalang joylashuv alohida [Fetal Lie](ValueSet-fetal-lie-vs.html) kodi bilan yuboriladi. Manba kodlari [DMED ConceptMap](ConceptMap-dmed-form-096-fetal-presentation-cm.html) da moslashtirilgan.

| UZ | RU | FHIR yo'li | Kod | Misol qiymati |
|----|----|------------|------|---------------|
| Bo'yi | Рост | Observation.valueQuantity | LOINC `8302-2` "Body height" | 164 cm |
| Vazni | Вес | Observation.valueQuantity | LOINC `29463-7` "Body weight" | 72 kg |
| Tana harorati | Температура тела | Observation.valueQuantity | LOINC `8310-5` "Body temperature" | 36.7 Cel |
| Homiladorliklar soni | Какая беременность | Observation.valueInteger | LOINC `11996-6` "[#] Pregnancies" | 3 |
| Tug'ruqlar soni | Какие роды | Observation.valueInteger | LOINC `11977-6` "[#] Parity" | 2 |
| Oxirgi hayz sanasi | Дата последней менструации | Observation.valueDateTime | LOINC `8665-2` "Last menstrual period start date" | 2025-11-10 |
| Homilaning birinchi qimirlashi | Первое шевеление плода | Observation.valueDateTime | LOINC `57065-5` "Quickening date" | 2026-03-25 |
| Chanoq o'lchovlari | Размеры таза | Observation.component.valueQuantity | `code` [Form111 General Observation Code](ValueSet-form111-general-observation-code-vs.html) `chr-0035-00002` "Pelvis measurements" | - |
| D. spinarum | D. spinarum | *(o'sha Observation).component* | `chr-0035-00003` "Distantia spinarum (D.sp)" | 25 cm |
| D. cristarum | D. cristarum | *(o'sha Observation).component* | `chr-0035-00004` "Distantia cristarum (D.Cr)" | 28 cm |
| D. trochanterica | D. trochanterica | *(o'sha Observation).component* | `chr-0035-00005` "Distantia trochanterica (D.troch)" | 31 cm |
| C. externa | C. externa | *(o'sha Observation).component* | `chr-0035-00006` "Conjugata externa (C.ext)" | 20 cm |
| C. diagonalis | C. diagonalis | *(o'sha Observation).component* | `chr-0035-00007` "Conjugata diagonalis (C.diag)" | 12.5 cm |
| C. vera | C. vera | *(o'sha Observation).component* | `chr-0035-00008` "Conjugata vera (C.vera)" | 11 cm |
| Chanoq aylanasi | Окружность таза | *(o'sha Observation).component* | [Pregnancy Monitoring Observation Code](ValueSet-form111-pregnancy-monitoring-observation-code-vs.html) `chr-0023-00002` "Pelvic circumference" | 96 cm |
| Qorin aylanasi | Окружность живота | Observation.valueQuantity | SNOMED `396552003` "Abdominal circumference", 111-shakldagi kabi | 104 cm |
| Bachadon tubi balandligi | Высота стояния дна матки | Observation.valueQuantity | LOINC `11881-0` "Uterus Fundal height Tape measure" | 38 cm |
| Qindan ajralma | Выделения из влагалища | Observation.valueCodeableConcept | `code` SNOMED `271939006` "Vaginal discharge"<br>`value` [Vaginal Discharge Color](ValueSet-vaginal-discharge-color-vs.html) | Bloodstained (`289547007`) |
| Homilaning joylashuvi | Положение плода | Observation.valueCodeableConcept (`focus` = chaqaloq paneli yoki panellari) | `code` [Maternal and Fetal Examination Codes](ValueSet-maternal-examination-observation-code-vs.html) SNOMED `249062004` "Lie of fetus"<br>`value` [Fetal Lie](ValueSet-fetal-lie-vs.html) | Longitudinal lie (`249063009`), ikkala homila |
| Homilaning pozitsiyasi va turi | Позиция и вид плода | Observation.valueCodeableConcept.text (`focus` = chaqaloq paneli yoki panellari) | SNOMED `364607000` "Position of fetus" | First position, anterior variety; second position, posterior variety |
| Homilaning oldinda keluvchi qismi | Предлежание плода | Observation.valueCodeableConcept (`focus` = chaqaloq paneli yoki panellari) | `code` SNOMED `271692001` "Presentation of fetus"<br>`value` [Fetal Presentation](ValueSet-fetal-presentation-vs.html) | Cephalic (`1209182005`); breech (`6096002`) |
| Yurak urishi eshitiladigan joy | Место выслушивания сердцебиения | Observation.valueString (`focus` = chaqaloq paneli yoki panellari) | SNOMED `373720003` "Site of loudest fetal heart sounds" | Left of the midline, below the umbilicus |
| Homila yurak urishi | Сердцебиение плода | Observation.valueQuantity (`focus` = chaqaloq paneli yoki panellari) | LOINC `55283-6` "Fetal Heart rate" | 142 /min; 136 /min |
| Homilaning taxminiy vazni | Предполагаемая масса плода | Observation.valueQuantity (`focus` = chaqaloq paneli yoki panellari) | LOINC `11727-5` "Fetal Body weight estimated by US" | 2900 g; 2750 g |
| Oldinda keluvchi qismning joylashuvi | Расположение предлежащей части | Observation.valueString (`focus` = chaqaloq paneli yoki panellari) | [Maternal and Fetal Examination Codes](ValueSet-maternal-examination-observation-code-vs.html) SNOMED `364610007` "Engagement of presenting part" | Engaged at the pelvic inlet |
| Tug'ruq faoliyati | Родовая деятельность | Observation.valueDateTime (sana, yoki sana va vaqt) | LOINC `56866-7` "Onset of painful contractions" | 2026-08-16 |

---

### 5. Tug'ruqning kechishi

Bo'lim kodi: LOINC `57074-7` "Labor and delivery process Narrative", 111-shakldagi kabi.

Tug'ruq boshlanishidan yo'ldosh tushguncha davom etadi. Davomiylik daqiqalarda beriladi: shakldagi 01:30 - bu 90 min.

| UZ | RU | FHIR yo'li | Kod | Misol qiymati |
|----|----|------------|------|---------------|
| Tug'ruqning boshlanishi va tugashi, umumiy davomiyligi | Начало и окончание родов, общая продолжительность | Observation.effectivePeriod; valueQuantity | [Labor, Delivery and Newborn Codes](ValueSet-labor-delivery-and-newborn-code-vs.html) SNOMED `271562002` "Total duration of labor" | 06:10 - 12:37, 387 min |
| Tug'ruqning alohida xususiyatlari | Особенности родов | Observation.valueString | [Labor, Delivery and Newborn Codes](ValueSet-labor-delivery-and-newborn-code-vs.html) `chr-0035-00012` "Special features of delivery", 111-shakldagi kabi | Twin delivery, second twin delivered 7 minutes after the first |
| I davr | I период | Observation.valueQuantity | SNOMED `169821004` "Duration of first stage of labor" | 355 min |
| II davr | II период | Observation.valueQuantity | SNOMED `169822006` "Duration of second stage of labor" | 22 min |
| III davr; tug'ilishdan yo'ldosh tushguncha | III период; от рождения до выделения последа | Observation.valueQuantity | SNOMED `169823001` "Duration of third stage of labor" | 10 min |
| Qog'onoq suvi ketgan vaqt | Время излития вод | Observation.valueDateTime | SNOMED `289251005` "Time rupture of membranes detected" | 2026-08-16T10:05:00+05:00 |
| Qog'onoq suvi hajmi | Объём околоплодных вод | Observation.valueQuantity | [Amniotic Fluid Volume Code](ValueSet-amniotic-fluid-volume-measurement-code-vs.html) `chr-0087-0001` "Amniotic fluid volume" | 650 mL |
| Qog'onoq suvi | Характер околоплодных вод | Observation.valueCodeableConcept | `code` [Amniotic Fluid Appearance Code](ValueSet-amniotic-fluid-observation-code-vs.html) LOINC `1887-9` "Appearance of Amniotic fluid"<br>`value` [Amniotic Fluid Characteristic](ValueSet-amniotic-fluid-characteristic-vs.html), yoki tavsif erkin matn bo'lsa, `valueString` | Clear (`168090003`) |
| Bachadon bo'yni to'liq ochilgan vaqt | Время полного раскрытия | Observation.valueQuantity; effectiveDateTime | [Cervical Dilation Code](ValueSet-cervical-dilation-measurement-code-vs.html) SNOMED `289825001` "Diameter of cervical dilatation" | 10 cm, 2026-08-16T12:05:00+05:00 |
| Kuchanish boshlangan vaqt | Начало потуг | Observation.valueDateTime | faqat `code.text`, hozircha kod yo'q | 2026-08-16T12:10:00+05:00 |
| Tug'ruqni qabul qildi | Роды принимала | Procedure.performer.function; performer.actor | `code` SNOMED `236973005` "Delivery procedure"<br>`function` [Birth Attendant](CodeSystem-birth-attendant-cs.html) `chr-0091-0001` "Birth attendant" | Tursunova N.S. |
| Psixologik yordam va uning natijasi | Психологическая поддержка и её результат | Procedure.code; outcome | `code` SNOMED `698506008` "Supportive counseling"<br>`outcome` [Intervention Effectiveness](ValueSet-intervention-effectiveness-vs.html) | Successful (`385669000`) |
| Og'riqsizlantirish uchun dori vositalari | Обезболивающие препараты | [MedicationAdministration](https://hl7.org/fhir/R5/medicationadministration.html).medication; occurence[x]; dosage | SNOMED CT | Analgesic (`373265006`) |
| Yuborilgan dori vositalarining samarasi | Эффект введённых препаратов | Observation.valueCodeableConcept (`focus` = MedicationAdministration) | `code` [Labor Pain Relief Effect Code](ValueSet-maternal-labor-medication-effect-code-vs.html) `chr-0127-0001` "Effect of administered medication"<br>`value` [Intervention Effectiveness](ValueSet-intervention-effectiveness-vs.html) | Successful (`385669000`) |

---

### 6. Chaqaloqlar haqida ma'lumot

Bo'lim kodi: LOINC `57075-4` "Newborn delivery information".

Har bir chaqaloq alohida Patient va bitta panel Observation: `code` `chr-0035-00013` "Live/stillbirth status", `subject` shu Patient, `hasMember` esa bolaning Observation'larini sanaydi, ularda ham `subject` bola. Bola [097-shakl](form-097-mapping.html)dagi kabi identifikatsiya qilinadi: tirik tug'ilgan bola - JShShIR bo'yicha, o'lik tug'ilgan bola va bog'lanishdan oldin vafot etgan tirik tug'ilgan bola - vaqtinchalik tibbiy karta raqami bo'yicha, `deceased[x]` bilan. 4-bo'limdagi homila Observation'lari panelga `focus` orqali havola qiladi. JShShIRdan tug'ilgandan keyingi vafotgacha bo'lgan qatorlar har bir chaqaloq uchun takrorlanadi; sonlar, yo'ldosh, pardalar va qon yo'qotish tug'ruq uchun bir marta, ularda `subject` ona.

| UZ | RU | FHIR yo'li | Kod | Misol qiymati |
|----|----|------------|------|---------------|
| Chaqaloqning JShShIRi | ПИНФЛ новорождённого | Patient.identifier[nationalId]; gender; birthDate; multipleBirthInteger | `system` `https://dhp.uz/fhir/core/sid/pid/uz/ni`<br>`type` `NI`; tirik tug'ilgan bola uchun majburiy, `active` `true` bilan; egizaklarda `multipleBirthInteger` = tug'ilish tartibi | 51608260100012 |
| Chaqaloqning vaqtinchalik identifikatori | Временный идентификатор новорождённого | Patient.identifier | `use` `temp`, `type` `MRT` "Temporary Medical Record Number"<br>`system` `https://dhp.uz/fhir/core/sid/pid/uz/prn/{soliq-id}/mrt` tug'ruqxona STIR bilan<br>`value` = yuboruvchi tizimdagi chaqaloqning ichki identifikatori. O'lik tug'ilgan bola va bog'lanishdan oldin vafot etgan tirik tug'ilgan bola uchun JShShIR o'rniga yuboriladi, 097-shakldagi bilan bir xil | 3f6c2a9e-8b1d-4c7a-9e2f-5a1b7d0c4e88 |
| Vafot etgan | Умерший | Patient.deceased[x] | 097-shakldagi kabi: vafot vaqti ma'lum bo'lsa `deceasedDateTime` = vafot vaqti (o'lik tug'ilganda - tug'ilish vaqti), aks holda `deceasedBoolean` `true`; bola tirik ekan, yuborilmaydi | 2026-08-16 |
| Bola tirik / o'lik tug'ilgani | Ребёнок родился живым / мёртвым | Observation.valueCodeableConcept; effectiveDateTime; hasMember | `code` [Form111 General Observation Code](ValueSet-form111-general-observation-code-vs.html) `chr-0035-00013` "Live/stillbirth status", 111-shakldagi kabi<br>`value` [Newborn Birth Condition](ValueSet-form111-newborn-birth-condition-vs.html)<br>`effectiveDateTime` = tug'ilgan vaqti<br>`subject` = chaqaloqning Patient'i | Livebirth (`281050002`); [antenatal](Bundle-example-form-096-antepartum-stillbirth.html) va [intranatal](Bundle-example-form-096-intrapartum-stillbirth.html) o'lik tug'ilish misollariga qarang |
| Tug'ilish tartibi | Порядок рождения | Observation.valueInteger (chaqaloq paneli a'zosi) | [Labor, Delivery and Newborn Codes](ValueSet-labor-delivery-and-newborn-code-vs.html) LOINC `73771-8` "Birth order" | 1; 2 |
| Jinsi | Пол | Observation.valueCodeableConcept (chaqaloq paneli a'zosi) | `code` LOINC `76689-9` "Sex assigned at birth"<br>`value` [AdministrativeGender](https://hl7.org/fhir/R5/valueset-administrative-gender.html) | male; female |
| Tug'ruq turi | Вид родов | Observation.valueCodeableConcept (chaqaloq paneli a'zosi) | `code` LOINC `57071-3` "Obstetric delivery method"<br>`value` [Birth Type](ValueSet-form111-birth-type-vs.html), 111-shakldagi kabi | Vaginal delivery (`289259007`) |
| Oldinda kelgan qismi | Предлежание | Observation.valueCodeableConcept (chaqaloq paneli a'zosi) | `code` SNOMED `271692001` "Presentation of fetus"<br>`value` [Fetal Presentation](ValueSet-fetal-presentation-vs.html); faqat manba har bir chaqaloq uchun yuritsa yuboriladi | Cephalic (`1209182005`); breech (`6096002`) |
| Vazni | Масса | Observation.valueQuantity (chaqaloq paneli a'zosi) | [Labor, Delivery and Newborn Codes](ValueSet-labor-delivery-and-newborn-code-vs.html) LOINC `8339-4` "Birth weight Measured" | 2850 g; 2700 g |
| Bo'yi | Рост | Observation.valueQuantity (chaqaloq paneli a'zosi) | LOINC `89269-5` "Body height Measured --at birth" | 49 cm; 48 cm |
| Bosh aylanasi | Окружность головы | Observation.valueQuantity (chaqaloq paneli a'zosi) | LOINC `9843-4` "Head Occipital-frontal circumference" | 34 cm; 33 cm |
| Ko'krak aylanasi | Окружность груди | Observation.valueQuantity (chaqaloq paneli a'zosi) | SNOMED `248366000` "Chest circumference" | 32 cm; 31 cm |
| Umumiy ahvoli | Общее состояние | Observation.valueCodeableConcept (chaqaloq paneli a'zosi) | `code` `chr-0005-00003` "General condition"<br>`value` [Satisfactory Status](ValueSet-satisfactory-status-vs.html) | Satisfactory (`162669003`) |
| Apgar bahosi | Оценка по Апгар | Observation.valueInteger (chaqaloq paneli a'zosi) | LOINC `9272-6` "1 minute Apgar Score" | 8 |
| Kindik uzunligi | Длина пуповины | Observation.valueQuantity (chaqaloq paneli a'zosi) | SNOMED `249194006` "Length of umbilical cord" | 55 cm; 52 cm |
| Kindik o'ralishi | Обвитие пуповины | Observation.valueBoolean (chaqaloq paneli a'zosi) | faqat `code.text`, hozircha kod yo'q | false |
| Kindik xususiyatlari | Особенности пуповины | Observation.valueString (chaqaloq paneli a'zosi) | faqat `code.text`, hozircha kod yo'q | Three vessels, no true knot |
| Gonoblenoreya profilaktikasi | Профилактика гонобленнореи | Observation.valueBoolean; note (chaqaloq paneli a'zosi) | `code` [Newborn Eye Prophylaxis Code](ValueSet-newborn-eye-prophylaxis-code-vs.html) `chr-0085-0001` "Neonatal ocular prophylaxis against gonococcal ophthalmia"; dori `note`da | true |
| Homila asoratlari | Осложнения у плода | Observation.valueBoolean; note (chaqaloq paneli a'zosi) | `code` [Labor, Delivery and Newborn Codes](ValueSet-labor-delivery-and-newborn-code-vs.html) `chr-0035-00029` "Fetal complications"; izoh `note`da | false |
| Tug'ilgandan keyin vafot etdi | Умер после рождения | Observation.valueDateTime (chaqaloq paneli a'zosi) | LOINC `81956-5` "Date and time of death [TimeStamp]"; `value` = vafot vaqti | - |
| Tirik tug'ilganlar soni | Живорождённых | Observation.valueInteger (`subject` = ona) | LOINC `73773-4` "Number of infants in this delivery delivered alive" | 2 |
| O'lik tug'ilganlar soni | Мертворождённых | Observation.valueInteger (`subject` = ona) | SNOMED `252112002` "Number of stillbirths" | 0 |
| Tug'ilgandan keyin vafot etganlar soni | Умерших после рождения | Observation.valueInteger (`subject` = ona) | [Labor, Delivery and Newborn Codes](ValueSet-labor-delivery-and-newborn-code-vs.html) `chr-0035-00030` "Number of infants died after birth" | 0 |
| Yo'ldosh ajralishi | Отделение последа | Procedure.code; occurrenceDateTime | [Placenta Delivery Method](ValueSet-placenta-delivery-method-vs.html) | O'z-o'zidan ajraldi (`chr-0086-0002`) |
| Yo'ldosh butunligi | Целостность плаценты | Observation.valueCodeableConcept | `code` SNOMED `364343000` "Completeness of placenta"<br>`value` [Placenta and Membranes Completeness](ValueSet-tissue-integrity-status-vs.html) | Complete (`249170006`) |
| Pardalar butunligi | Целостность оболочек | Observation.valueCodeableConcept | `code` SNOMED `364351002` "Completeness of membranes"<br>`value` [Placenta and Membranes Completeness](ValueSet-tissue-integrity-status-vs.html) | Complete (`249181009`) |
| Qon yo'qotish | Кровопотеря | Observation.valueQuantity (`subject` = ona) | SNOMED `364332008` "Blood loss in labor" | 320 mL |

---

### 7. Tug'ruqdan keyingi davr

Bo'lim kodi: SNOMED `133906008` "Postpartum care", 111-shakldagi kabi.

Qatorlar kuzatuvning har bir kuni uchun takrorlanadi.

| UZ | RU | FHIR yo'li | Kod | Misol qiymati |
|----|----|------------|------|---------------|
| Umumiy ahvoli | Общее состояние | Observation.valueCodeableConcept | `code` [Postpartum Observation Codes](ValueSet-maternal-postpartum-assessment-code-vs.html) `chr-0005-00003` "General condition"<br>`value` [Satisfactory Status](ValueSet-satisfactory-status-vs.html) | Satisfactory, afebrile (`162669003`) |
| Sut bezlari | Молочные железы | Observation.valueString | LOINC `10193-1` "Physical findings of Breasts Narrative", 111-shakldagi kabi | Soft, lactation established |
| Bachadon tubi balandligi | Высота дна матки | Observation.valueQuantity | LOINC `11881-0` "Uterus Fundal height Tape measure" | 14 cm |
| Loxiyalar | Лохии | Observation.valueCodeableConcept | `code` SNOMED `364239002` "Lochia feature"<br>`value` loxiyalar haqidagi SNOMED topilmasi | Lochia rubra, moderate (`278072004`) |
| Siydik pufagi | Мочевой пузырь | Observation.valueString | SNOMED `249585009` "Urinary bladder finding" | Spontaneous urination |
| Ich kelishi | Стул | Observation.valueString | SNOMED `39211005` "Bowel action" | Normal |
| Ona patronajga muhtojmi | Нуждается ли мать в патронаже | Observation.valueBoolean | `code` [Labor, Delivery and Newborn Codes](ValueSet-labor-delivery-and-newborn-code-vs.html) `chr-0035-00028` "Mother needs patronage" | false |
| Davolash bo'yicha tavsiyalar | Рекомендации по лечению | Observation.valueString | faqat `code.text`, hozircha kod yo'q | Breastfeeding support, hydration and routine postpartum monitoring |
| Parhez stoli | Диетический стол | Observation.valueInteger | faqat `code.text`, hozircha kod yo'q | 15 |

---

### 8. Dori vositalarini buyurish va yuborish

Bo'lim kodi: LOINC `29549-3` "Medication administered Narrative".

| UZ | RU | FHIR yo'li | Kod | Misol qiymati |
|----|----|------------|------|---------------|
| Dori buyurilishi | Назначение лекарственного средства | [MedicationRequest](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-medicationrequest.html).medication; dosageInstruction | SNOMED CT | Acetaminophen (`387517004`), 500 mg orally every 8 hours as needed |
| Dori yuborilishi | Введение лекарственного средства | [MedicationAdministration](https://hl7.org/fhir/R5/medicationadministration.html).medication; occurence[x]; dosage | SNOMED CT | Acetaminophen (`387517004`), 500 mg |

---

### 9. Buyurilgan tekshiruvlar

Bo'lim kodi: LOINC `18776-5` "Plan of care note".

| UZ | RU | FHIR yo'li | Kod | Misol qiymati |
|----|----|------------|------|---------------|
| Tekshiruv buyurilishi | Назначение исследования | [ServiceRequest](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-servicerequest.html).code; authoredOn | LOINC | CBC panel - Blood by Automated count (`58410-2`) |
| Tekshiruv natijasi | Результат исследования | Observation.value[x] (`basedOn` = ServiceRequest) | LOINC | Hemoglobin 108 g/L (`718-7`) |

---

### 10. Buyurilgan muolajalar

Bo'lim kodi: LOINC `29554-3` "Procedure Narrative".

| UZ | RU | FHIR yo'li | Kod | Misol qiymati |
|----|----|------------|------|---------------|
| Muolaja buyurilishi | Назначение процедуры | ServiceRequest.code | muolajaning kodi bo'lmasa `code.text` | Perineal wound care |
| Muolaja bajarilishi | Выполнение процедуры | Procedure.code; occurrenceDateTime (`basedOn` = ServiceRequest) | muolajaning kodi bo'lmasa `code.text` | Perineal wound care, 2026-08-17T08:45:00+05:00 |

---

### 11. Ishlatilgan materiallar

Bo'lim kodi: LOINC `46264-8` "History of medical device use".

| UZ | RU | FHIR yo'li | Kod | Misol qiymati |
|----|----|------------|------|---------------|
| Ishlatilgan materiallar | Использованные материалы | [SupplyDelivery](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-supply-delivery.html).suppliedItem | SNOMED CT | Dressing (`129003000`), 2 |

---

### 12. Mehnatga layoqatsizlik varaqalari

Bo'lim kodi: LOINC `34109-9` "Note", 066-shakldagi kabi.

| UZ | RU | FHIR yo'li | Kod | Misol qiymati |
|----|----|------------|------|---------------|
| Mehnatga layoqatsizlik varaqasi | Листок нетрудоспособности | [SickLeaveCarePlan](StructureDefinition-sick-leave-careplan.html) | - | - |

---

### 13. Mas'ul shaxslar va imzolar

Bo'lim kodi: LOINC `51899-3` "Details Document".

| UZ | RU | FHIR yo'li | Kod | Misol qiymati |
|----|----|------------|------|---------------|
| Shifokor | Врач | PractitionerRole.practitioner; code | [UZ Core Position and Profession](https://dhp.uz/fhir/core/en/ValueSet-position-and-profession-vs.html) | Rasulova Malika Bahodirovna (`2222.1`) |
| Akusherka | Акушерка | PractitionerRole.practitioner; code | [UZ Core Position and Profession](https://dhp.uz/fhir/core/en/ValueSet-position-and-profession-vs.html) | Tursunova Nodira Saidovna (`3222.1`) |
| Imzo | Подпись | [Provenance](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-provenance.html).signature | `type` [UZ Core Signature Type](https://dhp.uz/fhir/core/en/CodeSystem-signature-type-cs.html) | soliqAuth, 2026-08-18T15:30:00+05:00 |

---

### Boshqa misollar

- [Antenatal o'lik tug'ilish](Bundle-example-form-096-antepartum-stillbirth.html)
- [Intranatal o'lik tug'ilish](Bundle-example-form-096-intrapartum-stillbirth.html)
- [Minimal hujjat](Bundle-example-form-096-minimal.html)
- [Lavozimi noma'lum muallif](Bundle-example-form-096-author-without-role.html)
