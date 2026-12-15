<style>
/* Per-form mapping-table column widths (003: long UZ/RU phrases, codes carry display names). */
.col-12 table { table-layout: fixed; width: 100%; }
.col-12 th, .col-12 td { overflow-wrap: anywhere; word-break: break-word; vertical-align: top; }
.col-12 th:nth-child(1), .col-12 td:nth-child(1) { width: 23%; }
.col-12 th:nth-child(2), .col-12 td:nth-child(2) { width: 23%; }
.col-12 th:nth-child(3), .col-12 td:nth-child(3) { width: 18%; }
.col-12 th:nth-child(4), .col-12 td:nth-child(4) { width: 19%; }
.col-12 th:nth-child(5), .col-12 td:nth-child(5) { width: 17%; }
</style>

> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### 003-shakl - Statsionar bemorning tibbiy kartasi

Ushbu sahifada [003-shakl](forms-volume-01-inpatient.html) (Statsionar bemorning tibbiy kartasi / Медицинская карта стационарного больного) maydonlarining FHIR resurslari bilan moslashtirilishi tavsiflanadi.

---

### Umumiy ma'lumot

003-shakl - butun statsionarda yotish davomida yuritiladigan to'liq tibbiy karta: yotqizish, birlamchi ko'rik, tashxislar, dori va muolaja varaqalari, harorat jadvali, kundalik hamda chiqarishdagi natija. Shakl ma'lumotlari [Form 003 Inpatient Medical Record Card Composition](StructureDefinition-form-003-inpatient-medical-record-composition.html) profiliga mos keluvchi FHIR hujjatiga birlashtirilgan bir nechta FHIR resurslari bilan moslashtiriladi. Imkoni bo'lgan joyda resurslar [UZ Core](https://dhp.uz/fhir/core/en/artifacts.html) profillariga mos keladi.

Qog'oz shaklda qiymat sana maydoni va vaqt maydoniga ajratilgan joylarda ular bitta FHIR [`dateTime`](https://hl7.org/fhir/R5/datatypes.html#dateTime) ga birlashtiriladi. Imzolar [Provenance](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-provenance.html) resurslari bilan ifodalanadi; imzolovchi mas'ul shaxslar «Mas'ul shaxslar» bo'limida PractitionerRole havolalari sifatida keltiriladi.

To'liq namunaviy nusxa uchun [003-shakl statsionar bemorning tibbiy kartasi misoli](Bundle-example-form-003-inpatient-medical-record.html)ga qarang.

---

### Maydonlarni moslashtirish

Xuddi shu moslashtirishni [shakllar ko'rgichida](form-explorer.html?form=003) umumiy ko'rinish, ma'lumotlar jadvali, xarita va shakl ko'rinishida ham ko'rish mumkin.

### UZ-003 Statsionar bemorning tibbiy kartasi - FHIR bilan moslashtirish

---

### Hujjat ma'lumotlari

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Hujjat instansiyasi UUID | Идентификатор документа | Composition.identifier | `urn:ietf:rfc:3986` | urn:uuid:861f9511-f30c-52e5-b827-557766550003 |
| Shakl raqami | Номер формы | Composition.identifier | `https://dhp.uz/fhir/core/sid/doc/uz/form-number` | 003 |
| Hujjat versiyasi UUID | Идентификатор версии документа | Bundle.identifier | `urn:ietf:rfc:3986` | urn:uuid:760e8400-e29b-41d4-a716-446655440003 |
| Hujjat holati | Статус документа | Composition.status | [Hujjat holatlari](document-statuses.html): `preliminary` statsionarda bo'lgan paytda, `final` karta yopilgach | final |
| Hujjat turi | Тип документа | Composition.type | [Composition Type](https://terminology.dhp.uz/fhir/core/ValueSet/composition-type-vs) `emdoc-0010-0003` "Patient Medical Record №", plus LOINC `34112-3` "Hospital Note" | - |
| Hujjat kategoriyasi | Категория документа | Composition.category | [Composition Category](https://terminology.dhp.uz/fhir/core/ValueSet/composition-category-vs) `Comp-001-0001` "Medical record" va [Document Category](CodeSystem-document-category-cs.html) `form-003` "Statsionar bemorning tibbiy kartasi" | - |
| Bemor | Пациент | Composition.subject | [Patient](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-patient.html) | Tursunov Alisher Valiyevich |
| Statsionarda yotish | Пребывание в стационаре | Composition.encounter | [Encounter](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-encounter.html) | Statsionarda yotish |
| Davolovchi shifokor | Лечащий врач | Composition.author | [PractitionerRole](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-practitioner-role.html) | Rasulov B.B. |
| Hujjat sanasi | Дата документа | Composition.date | - | 2026-02-18T09:00:00+05:00 |
| Hujjat egasi | Организация-хранитель документа | Composition.custodian | [Organization](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-organization.html) | Toshkent shahar klinik shifoxonasi |
| Muassasa STIR | ИНН учреждения | Organization.identifier[taxId] | `https://dhp.uz/fhir/core/sid/org/uz/soliq`, type `TAX` | 202345678 |
| Hujjat sarlavhasi | Заголовок документа | Composition.title | - | Form 003 - Inpatient Medical Record Card |

---

### Ma'muriy ma'lumotlar

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Muassasa nomi | Наименование учреждения | Organization.name | - | Toshkent shahar klinik shifoxonasi |
| Statsionar bemorning tibbiy karta raqami | Медицинская карта стационарного больного | Encounter.identifier; Composition.section[administrativeInformation].text | `system` `https://dhp.uz/fhir/core/sid/doc/uz/medical-record-number`: axborot tizimi bergan gospitalizatsiya identifikatori. Blankadagi karta raqami bo'lim matniga yoziladi | 20761; karta 38-2026 |
| Kasalxonaga yotqizilgan kun va vaqti | Дата и время поступления в стационар | Encounter.actualPeriod.start | - | 2026-02-08T10:00:00+05:00 |
| Kasalxonadan chiqarilgan kun va vaqti | Дата и время выписки из стационара | Encounter.actualPeriod.end | - | 2026-02-18T09:00:00+05:00 |
| Statsionar bo'limi | Отделение стационара | Encounter.location.location → [Location](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-location.html) | - | Therapeutic department |
| Statsionar xona raqami | Номер палаты | Location.identifier[unit].value | `type` [Location Kinds](https://dhp.uz/fhir/core/en/CodeSystem-location-kinds-cs.html) `Ward` "Palata" | 214 |
| Ko'chirilgan bo'lim | Переведён в отделение | Encounter.location (repeat) + Encounter.location.period | - | - |
| Yotib davolangan kunlar soni | Количество проведённых койко-дней | Encounter.length | Kunlar, yuqoriga yaxlitlangan; UCUM `d` | 10 d |

---

### Shaxsiy ma'lumotlar

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Bemorning F.I.Sh. | ФИО пациента | Patient.name:official | - | Tursunov Alisher Valiyevich |
| Bemorning tug'ilgan sanasi | Дата рождения пациента | Patient.birthDate | - | 1990-04-12 |
| Bemorning jinsi | Пол пациента | Patient.gender; Patient.gender.extension[gender-other] | [Administrative Gender](https://dhp.uz/fhir/core/en/ValueSet-administrative-gender-vs.html); `other` requires the [Gender Other](https://dhp.uz/fhir/core/en/StructureDefinition-gender-other.html) extension | male |
| Med ID raqami | Med ID пациента | Patient.identifier[healthCardId].value | - | HC-2026-00042 |
| Bemorning yashash joyi | Место жительства пациента | Patient.address:uzAddress (use = home) | - | Toshkent, Yunusobod, 12-mavze, 15-uy |
| Qon guruhi | Группа крови | [Observation](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-observation.html).valueCodeableConcept | `code` LOINC `883-9` "ABO group [Type] in Blood"<br>`value` [Blood Group](https://terminology.dhp.uz/fhir/core/ValueSet/blood-group-vs), [qon guruhi ConceptMap](ConceptMap-dmed-form-111-blood-group-cm.html) bo'yicha | A (II) (`112144000`) |
| Rezus mansubligi | Резус-фактор | Observation.valueCodeableConcept | `code` LOINC `10331-7` "Rh [Type] in Blood"<br>`value` [Blood Rh](https://terminology.dhp.uz/fhir/core/ValueSet/blood-rh-vs), [Rh omili ConceptMap](ConceptMap-dmed-form-111-rhesus-factor-cm.html) bo'yicha | Rh positive (`165747007`) |
| Bemorning bo'yi | Рост пациента | Composition.section[personalInformation].text; Observation.valueQuantity only with a source measurement date | LOINC `8302-2` "Body height" | 178 cm |
| Bemorning vazni | Вес пациента | Composition.section[personalInformation].text; Observation.valueQuantity only with a source measurement date | LOINC `29463-7` "Body weight" | 82 kg |
| Bemorning harorati | Температура пациента | Composition.section[personalInformation].text; Observation.valueQuantity only with a source measurement date | LOINC `8310-5` "Body temperature" | 38.4 Cel |
| Dori vositasining nomi | Наименование лекарственного препарата | [AllergyIntolerance](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-allergy-intolerance.html).code | SNOMED CT / INN | Penicillin |
| Nojo'ya ta'sirining ko'rinishi | Проявление побочного действия | AllergyIntolerance.reaction.manifestation.concept.text | free text | Generalised urticaria |
| Yaqin qarindoshning yashash joyi | Место жительства близких родственников | [RelatedPerson](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-relatedperson.html).address | - | Toshkent, Yunusobod |
| Yaqin qarindoshning telefon raqami | Номер телефона близких родственников | RelatedPerson.telecom[phone].value | - | +998901112233 |


---

### Ijtimoiy-iqtisodiy ma'lumotlar

Qog'oz shaklda bu bitta maydon, 6-band, u bemorga qarab to'ldiriladi: ish joyi, kasbi va lavozimi yoki o'qish joyi, bolalar muassasasi yoki nogironlik. Har bir to'ldirilgan variant bitta Observation. Kodlanadigan variantlar (kasb, nogironlik) - SNOMED CT kuzatiladigan obyekti va tegishli milliy ValueSet'dan olingan qiymatli [UZCoreSocioeconomicObservation](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-socioeconomic-observation.html). Ish joyi, o'qish joyi va bolalar muassasasi erkin matn, shuning uchun ular `valueString` bilan oddiy Observation.

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Ish joyi | Место работы | Observation.valueString | LOINC `80427-8` "Employer name [Identifier]" | Yunusobod avtoservis |
| Kasbi yoki lavozimi | Профессия или должность | [UZCoreSocioeconomicObservation](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-socioeconomic-observation.html).valueCodeableConcept | `code` SNOMED `14679004` "Occupation", as in Form 111<br>`value` [Position and Profession](https://dhp.uz/fhir/core/en/ValueSet-position-and-profession-vs.html) | Car mechanic (`7231.1`) |
| O'qish joyi | Место учёбы | Observation.valueString | LOINC `66280-9` "School Name" | - |
| Bolalar muassasasi | Детское учреждение | Observation.valueString | [Form 003 Observation Code](CodeSystem-form-003-observation-code-cs.html) `children-institution` "Children's institution" | - |
| Nogironlik turi | Вид инвалидности | UZCoreSocioeconomicObservation.valueCodeableConcept | [Benefits](https://dhp.uz/fhir/core/en/ValueSet-benefits-vs.html) | - |
| Nogironlik guruhi | Группа инвалидности | UZCoreSocioeconomicObservation.valueCodeableConcept | [Disability Levels](https://dhp.uz/fhir/core/en/ValueSet-disability-vs.html) | - |
| Urush nogironi | Инвалид войны | UZCoreSocioeconomicObservation.valueCodeableConcept | [Benefits](https://dhp.uz/fhir/core/en/CodeSystem-benefits-cs.html) `regis0004.00004` "Disabled persons and war participants of 1941-1945, as well as persons treated as such" | - |

---

### Yotqizish haqida ma'lumot

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Bemor yuborilgan shifoxona nomi | Кем направлен больной | Encounter.admission.origin → Organization | - | Yunusobod tuman oilaviy poliklinikasi |
| Kasalxonaga shoshilinch tarzda keltirilgan | Пациент доставлен экстренно | Encounter.priority | [ActPriority](https://terminology.hl7.org/ValueSet-v3-ActPriority.html) `EM` "emergency" / `R` "routine" | Emergency |
| Tez tibbiy yordam transportida keldi | Доставлен транспортом скорой помощи | Observation.valueBoolean | LOINC `LP97912-7` "Ambulance transport" | true |
| Bemorni tashish usuli | Способ транспортировки пациента | Observation.valueCodeableConcept | `code` [Form 003 Observation Code](CodeSystem-form-003-observation-code-cs.html) `patient-transport-mobility` "Patient transport mobility"<br>`value` [Patient Transport Mobility](CodeSystem-patient-transport-mobility-cs.html), [tashish usuli ConceptMap](ConceptMap-dmed-form-003-transporting-method-cm.html) bo'yicha | `chr-0033-0003` "Yura oladi" |
| Kasalxonaga yotqizish sababi | Причина госпитализации | Observation.valueCodeableConcept | `code` SNOMED CT `1269557005` "Reason for hospital admission"<br>`value` [Hospitalization reason](ValueSet-hospitalization-reason-vs.html), [yotqizish sababi ConceptMap](ConceptMap-dmed-form-003-hospitalization-reason-cm.html) bo'yicha | `64572001` "Disease" |
| Kasallik/jarohatdan keyin yotqizishgacha o'tgan vaqt | Время от начала заболевания/травмы до госпитализации | — | Joriy DMED integratsiyasida yuborilmaydi | — |
| Bemorni kelish usuli | Метод прибытия пациента | Encounter.admission.admitSource | [Admit Source Local](https://dhp.uz/fhir/core/en/CodeSystem-admit-source-local-cs.html) | `mserv-0006-00004` "Emergency medical service" |
| Bemor yo'llanmasidagi tashxis | Диагноз в направлении | [Condition](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-condition.html).code; Condition.category | `code` ICD-10<br>`category` [Diagnosis Role](CodeSystem-diagnosis-role-integration.html) `referral` "Referring institution diagnosis" | `J18.9` "Pneumonia, unspecified" |
| Qabulxonada qo'yilgan tashxis | Диагноз в приёмном отделении | Condition.code; Condition.category | `code` ICD-10<br>`category` [Diagnosis Role](CodeSystem-diagnosis-role-integration.html) `admission` "Admission diagnosis" | `J18.9` "Pneumonia, unspecified" |
| Kasalxonada qo'yilgan tashxis | Больничный диагноз (строка 39) | Condition.code; Composition.section[admissionInformation].text | ICD-10 | - |
| Tashxis qo'yilgan sana | Дата установления диагноза | Composition.section[admissionInformation].text | - | 2026-02-08 |

---

### Qabulda tekshiruv

Birlashtirilgan «qabulda tekshiruv» bloki har bir tekshiruv uchun alohida resursga yoyiladi. DMED tahlil nomi tekshiruv kodiga [ushbu ConceptMap](ConceptMap-dmed-form-003-analyses-cm.html) bo'yicha moslashtiriladi.

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Qon RW | RW | Observation.valueCodeableConcept | `code` LOINC `22461-8` "Reagin Ab [Presence] in Serum", 111-shakldagi kabi<br>`value` [Positive / Negative Result](ValueSet-positive-negative-result-vs.html) | `260385009` "Negative" |
| OITS | ВИЧ | Observation.valueCodeableConcept | `code` LOINC `56888-1` "HIV 1+2 Ab+HIV1 p24 Ag [Presence] in Serum or Plasma by Immunoassay", 066-shakldagi kabi; ekspress test LOINC `80387-4` "HIV 1+2 Ab [Presence] in Serum, Plasma or Blood by Rapid immunoassay"<br>`value` [Positive / Negative Result](ValueSet-positive-negative-result-vs.html) | `260385009` "Negative" |
| Axlat poshevi | Посев кала | Observation.valueCodeableConcept | `code` LOINC `625-4` "Bacteria identified in Stool by Culture"<br>`value` [Positive / Negative Result](ValueSet-positive-negative-result-vs.html) | `260385009` "Negative" |
| Pedikulyoz | Педикулёз | Observation.valueCodeableConcept | `code` SNOMED CT `20848007` "Infestation caused by Pediculus"<br>`value` [Positive / Negative Result](ValueSet-positive-negative-result-vs.html) | `260385009` "Negative" |
| Mavhum kasalliklar | Прочие заболевания | Observation.valueString | [Form 003 Observation Code](CodeSystem-form-003-observation-code-cs.html) `other-diseases` "Other diseases" | - |

---

### Birlamchi ko'rik varaqasi

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Bemorni tekshirish sanasi va vaqti | Дата и время осмотра пациента | Composition.section[primaryExamination].text | - | 2026-02-08T10:15:00+05:00 |
| Bemorning yoshi | Возраст пациента | derived from Patient.birthDate and the examination date | - | 35 |
| Shikoyatlar / Boshqa shikoyatlar | Жалобы / Другие жалобы | Observation.valueString | LOINC `8661-1` "Chief complaint - Reported" | Cough, fever, dyspnoea |
| Joylashuvi | Локализация | *(same Observation).bodySite* | [Body Site](https://dhp.uz/fhir/core/en/ValueSet-body-site-vs.html) | `266005` "Structure of lower lobe of right lung" |
| Xususiyati | Характер | *(same Observation).note.text* | free text | Acute onset, productive cough |
| Og'riqli xuruj boshlanishi | Начало приступа | *(same Observation).effectivePeriod.start* | - | 2026-02-04T20:00:00+05:00 |
| Anamnez | Анамнез | Composition.section[primaryExamination].section[anamnesis].text | LOINC `11329-0` "History general Narrative - Reported" | narrative |
| Umumiy hozirgi holat | Общее текущее состояние | Composition.section[primaryExamination].section[statusPraesens].text | LOINC `10210-3` "Physical findings of General status Narrative" | narrative |
| Mahalliy holat | Местное состояние | Composition.section[primaryExamination].section[statusLocalis].text | [Form 003 Composition Section Codes](CodeSystem-form-003-section-cs.html) `status-localis` "Status localis" | narrative |
| Tahminiy tashxis | Предварительный диагноз | Condition.code; Condition.category; Condition.verificationStatus | `code` ICD-10<br>`category` [Diagnosis Role](CodeSystem-diagnosis-role-integration.html) `main` "Main diagnosis"<br>`verificationStatus` `provisional` "Provisional" | `J18.9` "Pneumonia, unspecified" |

---

### Tekshiruv rejasi

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Tekshiruv rejasi | План обследования | Composition.section[examinationPlan].entry → [ServiceRequest](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-servicerequest.html); the result points back with `DiagnosticReport.basedOn` | LOINC `18776-5` "Plan of care note" | - |

---

### Diagnostik tekshiruv natijalari

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Qonning umumiy tahlili | Общий анализ крови | DiagnosticReport.code | [Lab Report Types](https://dhp.uz/fhir/core/en/CodeSystem-lab-report-types-cs.html) `lab-rep-01` "CBC panel" | - |
| Umumiy peshob tahlili | Общий анализ мочи | DiagnosticReport.code | [Lab Report Types](https://dhp.uz/fhir/core/en/CodeSystem-lab-report-types-cs.html) `lab-rep-05` "Urinalysis macro (dipstick) panel" | - |
| Biokimyoviy tahlil | Биохимический анализ | DiagnosticReport.code | [Lab Report Types](https://dhp.uz/fhir/core/en/CodeSystem-lab-report-types-cs.html) `lab-rep-07` "Comprehensive metabolic panel" | - |
| Koagulogramma | Коагулограмма | DiagnosticReport.code | [Lab Report Types](https://dhp.uz/fhir/core/en/CodeSystem-lab-report-types-cs.html) `lab-rep-02` "Coagulation panel" | - |
| EKG | ЭКГ | DiagnosticReport.code + conclusion | LOINC `11524-6` "EKG study" | Sinus tachycardia |
| Rentgenologik tekshiruv | Рентгенологическое исследование | DiagnosticReport.code | LOINC `18782-3` "Radiology Study observation (narrative)" | Right lower-lobe consolidation |
| UZI | УЗИ | DiagnosticReport.code | LOINC `25061-3` "US unspecified body region" | - |
| EFDGS | ЭФГДС | DiagnosticReport.code | SNOMED CT `76009000` "Esophagogastroduodenoscopy" | - |
| MSKT / MRT | МСКТ / МРТ | DiagnosticReport.code | LOINC `25045-6` "CT Unspecified body region" (CT) / `25056-3` "MR Unspecified body region" (MR) | - |
| Mutaxassis maslahati | Консультация специалиста | ServiceRequest.code | SNOMED CT `11429006` "Consultation" | - |

---

### Bo'lim shifokori ko'rigi

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Bo'lim shifokori ko'rigi (tekshiruv va davolash rejasi) | Осмотр врача отделения (план обследования и лечения) | Composition.section[departmentExamination].text (+ entry) | [Form 003 Composition Section Codes](CodeSystem-form-003-section-cs.html) `department-examination` "Department doctor examination" | narrative |

---

### Yakuniy tashxis

Har bir tashxis - bitta Condition, unga [Composition'ning rolga mos quyi bo'limi](StructureDefinition-form-003-inpatient-medical-record-composition.html#k-Composition.section:finalDiagnosis) havola qiladi, `Condition.category`da esa xuddi shu rol ko'rsatiladi.

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Asosiy | Основное заболевание | Composition.section[finalDiagnosis].section[main].entry → Condition.code; Condition.category; Condition.verificationStatus | `code` ICD-10<br>`category` [Diagnosis Role](CodeSystem-diagnosis-role-integration.html) `main` "Main diagnosis"<br>`verificationStatus` `confirmed` "Confirmed" | `J15.9` "Bacterial pneumonia, unspecified" |
| Asosiy kasallikning asorati | Осложнение основного заболевания | Composition.section[finalDiagnosis].section[complication].entry → Condition.code; Condition.category | `code` ICD-10<br>`category` [Diagnosis Role](CodeSystem-diagnosis-role-integration.html) `complication` "Complication" | `J90` "Pleural effusion, not elsewhere classified" |
| Aniqlangan yo'ldosh kasalliklar | Выявленные сопутствующие заболевания | Composition.section[finalDiagnosis].section[concomitant].entry → Condition.code; Condition.category | `code` ICD-10<br>`category` [Diagnosis Role](CodeSystem-diagnosis-role-integration.html) `concomitant` "Concomitant diagnosis" | `I10` "Essential (primary) hypertension" |
| Raqobat tashxis | Конкурирующий диагноз | Composition.section[finalDiagnosis].section[competing].entry → Condition.code; Condition.category | `code` ICD-10<br>`category` [Diagnosis Role](CodeSystem-diagnosis-role-integration.html) `competing` "Competing diagnosis" | - |
| Fon tashxis | Фоновый диагноз | Composition.section[finalDiagnosis].section[background].entry → Condition.code; Condition.category | `code` ICD-10<br>`category` [Diagnosis Role](CodeSystem-diagnosis-role-integration.html) `background` "Background diagnosis" | - |

---

### Jarrohlik amaliyotlari

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Jarrohlik operatsiyasi nomi | Наименование хирургической операции | [Surgical procedure](StructureDefinition-form-066-surgical-procedure.html).code | [ICHI Codes Accepted by DMED](https://terminology.dhp.uz/fhir/integrations/ValueSet/dmed-ichi-vs) | `JCB.JB.AE` "Percutaneous drainage of pleural cavity" |
| Jarrohlik operatsiyasi sanasi va vaqti | Дата и время хирургической операции | Procedure.occurrenceDateTime | - | 2026-02-10T11:30:00+05:00 |
| Og'riqsizlantirish usullari | Метод анестезии | Procedure.note.text | Erkin matn | Local anesthesia |
| Operatsiyadan keyingi asoratlar | Послеоперационные осложнения | Procedure.complication / Condition | SNOMED CT / ICD-10 | - |
| Shifokor F.I.Sh. | ФИО врача-хирурга | Procedure.performer.actor → PractitionerRole | - | Rasulov B.B. |
| Boshqa davolash turlari nomi | Наименование других видов лечения | Composition.section[surgicalProcedures].text | Erkin matn | - |

---

### Dori vositalarini buyurish varaqasi

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Dori-darmonlarni buyurish sanasi | Дата назначения лекарства | [MedicationRequest](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-medicationrequest.html).authoredOn | - | 2026-02-08T11:00:00+05:00 |
| Buyurilgan dori vositalari nomi | Название назначенного препарата | MedicationRequest.medication.concept | SNOMED CT or [UZ Core Medication Classification](https://dhp.uz/fhir/core/en/ValueSet-medication-classification-vs.html) | `372670001` "Ceftriaxone" |
| Buyurilgan dori vositalari miqdori | Количество назначенного препарата | MedicationRequest.dosageInstruction.doseAndRate.doseQuantity | UCUM | 2 g |
| Buyurilgan dori vositalari yuborish uslubi | Способ введения | MedicationRequest.dosageInstruction.route | [Route Code](https://dhp.uz/fhir/core/en/ValueSet-route-code-vs.html) | `47625008` "Intravenous route" |
| Muolajani bajarish vaqti | Время выполнения лечения | MedicationRequest.dosageInstruction.timing | - | 1x/24h |
| Muolajani bajarish sanasi | Дата исполнения лечения | [MedicationAdministration](https://hl7.org/fhir/R5/medicationadministration.html).occurenceDateTime | - | 2026-02-08T12:00:00+05:00 |
| Natija (shifokor / hamshira) | Результат (врач / медсестра) | MedicationAdministration.note.text + note.authorReference | - | First dose tolerated well |
| Dori-darmon va tibbiy buyum manbasi | Источник лекарств и медицинских изделий | MedicationRequest.insurance → [Coverage](https://hl7.org/fhir/R5/coverage.html) | [Coverage Type](https://dhp.uz/fhir/core/en/ValueSet-coverage-type-vs.html) | State Health Insurance treated case |
| Parhez stoli raqami | Назначение диетического стола № | Observation.valueCodeableConcept | `code` LOINC `81663-7` "Diet [Type]"<br>`value` [Hospital Diet Type](ValueSet-hospital-diet-type-vs.html) | `chr-0042-0024` "Diet table No. 15 (general table, no special restriction)" |

---

### Muolajalar varaqasi

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Tayinlangan / buyurilgan tekshiruv | Назначенное исследование | Composition.section[procedureSheet].entry → ServiceRequest / DiagnosticReport | [Service Request Code](https://dhp.uz/fhir/core/en/ValueSet-service-request-code-vs.html) | - |
| O'tkazilgan tekshiruv sanasi | Дата проведённого исследования | DiagnosticReport.effectiveDateTime | - | - |
| Buyurilgan muolajalar | Назначенные процедуры | ServiceRequest.code | [Service Request Code](https://dhp.uz/fhir/core/en/ValueSet-service-request-code-vs.html) | - |
| Bajarilgan muolajalar sanasi | Дата проведённой процедуры | Procedure.occurrenceDateTime | - | - |
| Ishlatiladigan materiallar | Используемые материалы | Procedure.used.concept / .reference | SNOMED CT / registry reference | - |

---

### Harorat jadvali

Ertalabki va kechqurungi o'lchovlar bir xil LOINC kuzatuvi bo'lib, `Observation.effectiveDateTime` bo'yicha farqlanadi.

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Bemorning kasallik kuni | День болезни пациента | Observation.valueInteger | [Form 003 Observation Code](CodeSystem-form-003-observation-code-cs.html) `day-of-illness` "Day of illness" | 6 |
| Bemorning kasalxonada bo'lgan kunlari | Дни пребывания в стационаре | derived from Encounter.actualPeriod.start | - | 1..31 |
| Yurak urishi (ertalab / kechqurun) | Пульс (утро / вечер) | Observation.valueQuantity | LOINC `8867-4` "Heart rate" | 96 /min |
| Qon bosimi (ertalab / kechqurun) | Артериальное давление (утро / вечер) | Observation.component.valueQuantity | LOINC `85354-9` "Blood pressure panel" + `component` LOINC `8480-6` "Systolic blood pressure" / `8462-4` "Diastolic blood pressure" in `mm[Hg]` | 134 / 84 |
| Harorat (ertalab / kechqurun) | Температура (утро / вечер) | Observation.valueQuantity | LOINC `8310-5` "Body temperature" | 37.6 Cel |
| Nafas olish tezligi | Частота дыхания | Observation.valueQuantity | LOINC `9279-1` "Respiratory rate" | 20 /min |
| Og'irligi | Вес | Observation.valueQuantity | LOINC `29463-7` "Body weight" | 82 kg |
| Qabul qilingan suyuqlik miqdori | Количество принятой жидкости | Composition.section[temperatureChart].text | Source amount and interval, if recorded; no assumed 12-hour interval | 600 mL |
| Bir kunlik siydik miqdori | Суточное количество мочи | Observation.valueQuantity | LOINC `9192-6` "Urine output 24 hour" | 1650 mL/(24.h) |

---

### Kasallik kechishi

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Dinamikadagi ahvoli | Состояние в динамике | Composition.section[clinicalCourse].text | LOINC `8648-8` "Hospital course note" | Afebrile from day 5, resolving |
| Shifokor tavsiyalari | Рекомендации врача | [CarePlan](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-careplan.html).description | - | Oral antibiotics, GP review in 3 days |
| Kundalik / Shifokor yozuvlari | Дневник / Записи врача | Composition.section[clinicalCourse].section[diary].text | LOINC `11506-3` "Progress note" | Source date/time + narrative |

---

### Gospitalizatsiya yakunlari

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Mazkur yil davomida shu kasallik bo'yicha kasalxonaga yotishi | Госпитализация по данному заболеванию в текущем году | Encounter.admission.reAdmission | [Re-admission Local](https://dhp.uz/fhir/core/en/CodeSystem-re-admission-local-cs.html), as in Form 066 | `first-time` "First time" |
| Yillik kasalxonaga yotqizilganlarning umumiy soni | Общее количество госпитализаций за год | Observation.valueInteger | [Form 003 Observation Code](CodeSystem-form-003-observation-code-cs.html) `same-condition-hospitalizations-this-year`; includes current stay, same condition | 1 |

---

### Davolash natijasi

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Davolash natijasi (chiqarish) | Результат лечения (выписка) | Encounter.admission.dischargeDisposition | [Encounter Discharge Disposition](https://dhp.uz/fhir/core/en/ValueSet-encounter-discharge-disposition-vs.html): discharged `mserv-0004-00004` "Discharged", transferred `other-hcf` "Other healthcare facility", died `exp` "Expired", [chiqarish natijasi ConceptMap](ConceptMap-dmed-form-003-result-treatment-discharge-disposition-cm.html) bo'yicha | `mserv-0004-00004` "Discharged" |
| Davolash natijasi (klinik holat) | Результат лечения (клинический исход) | Encounter.subjectStatus | [Patient status when receiving care inpatient](https://dhp.uz/fhir/core/en/CodeSystem-encounter-local-subject-status-cs.html) | `loc-cs-002` "Improved" |
| Vafot etish holati | Контекст смерти | Observation.valueCodeableConcept | `code` [Form 003 Observation Code](CodeSystem-form-003-observation-code-cs.html) `death-context` "Death context"<br>`value` [Death Context](ValueSet-death-context-vs.html), [vafot holati ConceptMap](ConceptMap-dmed-form-003-result-treatment-death-cm.html) bo'yicha, shu jumladan tug'ruqdan oldin yoki keyin onalar o'limi uchun SNOMED CT `31868001` / `5866003`. Vafot faqat hujjatda qayd etiladi: Patient yangilanmaydi va `deceased[x]`ni o'z ichiga olmaydi | - |
| Boshqa muassasaga o'tkazilgan | Переведён в другое учреждение | Encounter.admission.destination → Organization | - | - |
| Ish qobiliyatining holati | Состояние трудоспособности | Observation.valueCodeableConcept | [Work Capacity Status](CodeSystem-work-capacity-status-cs.html), [mehnat qobiliyati ConceptMap](ConceptMap-dmed-form-003-working-capacity-cm.html) bo'yicha | `chr-0036-0001` "Work capacity fully restored" |
| Ekspertizaga yuborish uchun xulosa | Заключение для направления на экспертизу | Composition.section[treatmentOutcome].section[expertiseReferralConclusion].text | [Form 003 Composition Section Codes](CodeSystem-form-003-section-cs.html) `expertise-referral-conclusion` "Conclusion for referral to medical expertise" | narrative |
| Alohida belgilar | Особые признаки | Composition.section[treatmentOutcome].section[specialMarks].text | [Form 003 Composition Section Codes](CodeSystem-form-003-section-cs.html) `special-marks` "Special marks" | narrative |

---

### Vaqtinchalik mehnatga layoqatsizlik

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Mehnatga yaroqsizlik varog'i raqami | Идентификатор больничного листа | [SickLeaveCarePlan](StructureDefinition-sick-leave-careplan.html).identifier | `system` `https://dhp.uz/fhir/core/sid/doc/uz/sickleave` | SL-2026-778812 |
| Ochilgan sana | Дата открытия | CarePlan.period.start | - | 2026-02-08 |
| Yopilgan sana | Дата закрытия | CarePlan.period.end | - | 2026-02-20 |
| Varaqa turi | Вид листка нетрудоспособности | CarePlan.category | [Sick Leave Category](CodeSystem-sick-leave-category-cs.html) | `mserv-0005-00001` "Sick Leave Certificate" |
| Mehnatga layoqatsizlik sababi | Причина нетрудоспособности | CarePlan.addresses[reason].concept | [Care Plan Reason](CodeSystem-care-plan-reason-cs.html) | `emdoc-0001-0001` "disease" |

---

### O'limdan keyingi tibbiy xulosa

Faqat o'lim yuz berganda mavjud bo'ladi. Har bir o'lim sababi - bitta Condition, unga [Composition'ning rolga mos quyi bo'limi](StructureDefinition-form-003-inpatient-medical-record-composition.html#k-Composition.section:postmortemConclusion) havola qiladi, `Condition.category`da esa xuddi shu rol ko'rsatiladi.

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Kasallik haqidagi yakuniy tibbiy xulosa | Окончательное медицинское заключение о заболевании | Composition.section[postmortemConclusion].text | LOINC `47046-8` "Summary of Death Note" | narrative |
| O'limga olib kelgan bevosita sabab | Непосредственная причина смерти | Composition.section[postmortemConclusion].section[immediateCauseOfDeath].entry → Condition.code; Condition.category | `code` ICD-10<br>`category` [Diagnosis Role](CodeSystem-diagnosis-role-integration.html) `immediate-cause-of-death` "Immediate cause of death" | - |
| O'lim sababini bevosita chaqiruvchi kasallik | Заболевание, вызвавшее непосредственную причину смерти | Composition.section[postmortemConclusion].section[underlyingCauseOfDeath].entry → Condition.code; Condition.category | `code` ICD-10<br>`category` [Diagnosis Role](CodeSystem-diagnosis-role-integration.html) `underlying-cause-of-death` "Underlying cause of death" | - |
| Asosiy kasallik | Основное заболевание | Composition.section[postmortemConclusion].section[mainDiseaseDeath].entry → Condition.code; Condition.category | `code` ICD-10<br>`category` [Diagnosis Role](CodeSystem-diagnosis-role-integration.html) `main-disease-death` "Main disease (cause of death)" | - |
| Boshqa muhim kasalliklar | Другие значимые заболевания | Composition.section[postmortemConclusion].section[otherSignificantDeath].entry → Condition.code; Condition.category | `code` ICD-10<br>`category` [Diagnosis Role](CodeSystem-diagnosis-role-integration.html) `other-significant-death` "Other significant diseases" | - |

---

### Mas'ul shaxslar

| UZ | RU | FHIR yo'li | Kod | Misol |
|----|----|------------|------|---------|
| Davolovchi shifokor | Лечащий врач | PractitionerRole.practitioner | [Position and Profession](https://dhp.uz/fhir/core/en/CodeSystem-position-and-profession-cs.html) | Rasulov B.B. |
| Bo'lim boshlig'i | Заведующий отделением | PractitionerRole.practitioner | [Position and Profession](https://dhp.uz/fhir/core/en/CodeSystem-position-and-profession-cs.html) `1342.18` "Head of department (health institution)" | Qodirov A.A. |
| Bosh shifokor muovini | Заместитель главного врача | PractitionerRole.practitioner | [Position and Profession](https://dhp.uz/fhir/core/en/CodeSystem-position-and-profession-cs.html) `1120.185` "Deputy chief physician" | Yusupova N.N. |
| Kompleks uchun mas'ul shaxs | Ответственное лицо за комплекс | PractitionerRole (Composition.section[responsiblePersons]) | - | - |
| Shifokor imzosi | Подпись врача | [Provenance](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-provenance.html).signature | [Signature Type](https://dhp.uz/fhir/core/en/ValueSet-signature-type-vs.html) | - |

---

### Bundle tuzilishi

003-shakl hujjati [Form003InpatientMedicalRecordComposition](StructureDefinition-form-003-inpatient-medical-record-composition.html) Composition'ini o'z ichiga olgan FHIR Bundle sifatida tuzilgan:

```
Bundle (hujjat)
├── Composition (Form003InpatientMedicalRecordComposition)
├── Patient (bemorning demografik ma'lumotlari)
├── Encounter (statsionarga yotqizish va chiqarish)
├── Organization[] (shifoxona, yo'llagan muassasa)
├── Location[] (bo'lim, palata)
├── Practitioner[] (davolovchi shifokor, bo'lim boshlig'i, bosh shifokor muovini)
├── PractitionerRole[] (mas'ul shaxslar)
├── Condition[] (yo'llanma, qabul, tahminiy va yakuniy tashxislar)
├── Observation[] (hayotiy ko'rsatkichlar, qon guruhi, ijtimoiy-iqtisodiy, qabulda tekshiruv, harorat jadvali, parhez stoli, mehnat qobiliyati)
├── AllergyIntolerance (dori reaksiyasi)
├── RelatedPerson (yaqin qarindosh)
├── DiagnosticReport[] (laboratoriya va instrumental tekshiruvlar)
├── ServiceRequest[] (buyurilgan tekshiruv va muolajalar)
├── Procedure[] (operatsiya, anesteziya, boshqa davolash turlari)
├── MedicationRequest[] / MedicationAdministration[] (buyuruvlar varaqasi)
├── Coverage (dori / moliyalashtirish manbai)
├── CarePlan[] (shifokor tavsiyalari, mehnatga layoqatsizlik varaqalari)
└── Provenance[] (imzolar, yozuv muallifligi)
```

### Misol

To'liq FHIR hujjati misoli uchun [003-shakl statsionar bemorning tibbiy kartasi misoli](Bundle-example-form-003-inpatient-medical-record.html)ga qarang.
