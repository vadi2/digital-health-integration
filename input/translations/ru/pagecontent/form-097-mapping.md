<style>
/* Per-form mapping-table column widths (097: long local-code paths across 11 sections). */
.col-12 table { table-layout: fixed; width: 100%; }
.col-12 th, .col-12 td { overflow-wrap: anywhere; word-break: break-word; vertical-align: top; }
.col-12 th:nth-child(1), .col-12 td:nth-child(1) { width: 18%; }
.col-12 th:nth-child(2), .col-12 td:nth-child(2) { width: 18%; }
.col-12 th:nth-child(3), .col-12 td:nth-child(3) { width: 22%; }
.col-12 th:nth-child(4), .col-12 td:nth-child(4) { width: 26%; }
.col-12 th:nth-child(5), .col-12 td:nth-child(5) { width: 16%; }
</style>

> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Форма 097 - Медицинская карта развития новорождённого

На этой странице описано сопоставление полей [Формы 097](forms-volume-01-inpatient.html) (Yangi tug'ilgan chaqaloq rivojlanishining tibbiy kartasi) с ресурсами FHIR.

---

### Обзор

Форма 097 фиксирует пребывание новорождённого в родильном доме от рождения до выписки, перевода или смерти: антенатальный анамнез матери, роды, первичный осмотр новорождённого, вскармливание, ежедневное наблюдение и врачебный осмотр, динамику массы тела, профилактику и иммунизацию, скрининг и выписку. Данные формы сопоставляются с несколькими ресурсами FHIR, объединёнными в FHIR-документ, который соответствует профилю [Form 097 Newborn Development Composition](StructureDefinition-form-097-newborn-development-composition.html). Где это возможно, ресурсы соответствуют профилям [UZ Core](https://dhp.uz/fhir/core/en/artifacts.html).

Каждый из 11 разделов Composition несёт собственный `section.code` (LOINC, если есть подходящее понятие, иначе локальный код из [Form 097 section codes](ValueSet-form-097-section-vs.html)) и перечисляет ресурсы, относящиеся к этой части формы.

Общие для Формы 096 и Формы 097 сведения о родах сохраняют мать в качестве субъекта и Encounter родов матери, поэтому оба документа описывают одни и те же роды с одними и теми же бизнес-идентификаторами.

Когда отправляется форма 097: для живорождённого ребёнка - только после того, как система-отправитель связала новорождённого с идентифицированным пациентом, имеющим ПИНФЛ; Patient документа - этот пациент, идентифицированный по ПИНФЛ. Новорождённый, не связанный с таким пациентом, не отправляется, если только он не умер раньше: живорождённый, умерший до связывания, отправляется сразу после записи о смерти с временным номером медицинской карты, а ПИНФЛ добавляется в следующей версии, если будет выдан. Для мертворождённого форма 097 отправляется сразу после протокола родов с временным номером медицинской карты, поскольку ПИНФЛ ему не выдаётся.

Полный пример экземпляра см. в [примере Формы 097](Bundle-example-form-097-newborn-development.html).

---

### Сопоставление полей

Это же сопоставление можно просмотреть в виде обзора, таблицы данных, карты и формы в [обозревателе форм](form-explorer.html?form=097).

### Форма 097 - Медицинская карта развития новорождённого - сопоставление с FHIR

---

### Информация о документе

| UZ | RU | Путь FHIR | Код | Пример значения |
|----|----|------------|------|---------------|
| Hujjat instansiyasi UUID | Идентификатор документа | Composition.identifier | `urn:ietf:rfc:3986` | urn:uuid:997f9511-f30c-52e5-b827-557766550097 |
| Shakl raqami | Номер формы | Composition.identifier | `https://dhp.uz/fhir/core/sid/doc/uz/form-number` | 097 |
| Hujjat holati | Статус документа | Composition.status | `final`, отправляется после закрытия карты при выписке, переводе или смерти, для мертворождённого - сразу после протокола родов, а для живорождённого, умершего до связывания с пациентом с ПИНФЛ, - сразу после записи о смерти; повторная редакция уже отправленного документа - `amended` | final |
| Hujjat turi | Тип документа | Composition.type | [Composition Type](https://terminology.dhp.uz/fhir/core/ValueSet/composition-type-vs) `emdoc-0010-0017` "Newborn development medical record", а также LOINC `18842-5` "Discharge summary" | - |
| Hujjat kategoriyasi | Категория документа | Composition.category | [Composition Category](https://terminology.dhp.uz/fhir/core/ValueSet/composition-category-vs) `Comp-001-0001` "Medical record" и [Document Category](ValueSet-document-category-vs.html) `form-097` "Newborn development medical record" | - |
| Yangi tug'ilgan chaqaloq | Новорождённый | Composition.subject | [Patient](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-patient.html) | Karimov Aziz Shavkatovich |
| Chaqaloqning JShShIRi | ПИНФЛ новорождённого | Patient.identifier[nationalId] | `system` `https://dhp.uz/fhir/core/sid/pid/uz/ni`<br>`type` `NI`; обязателен для живорождённого: ПИНФЛ идентифицированного пациента, с которым связан новорождённый. У мертворождённого отсутствует; у живорождённого, умершего до связывания, появляется только в следующей версии | 50106260100012 |
| Chaqaloqning vaqtinchalik identifikatori | Временный идентификатор новорождённого | Patient.identifier | `use` `temp`, `type` `MRT` "Temporary Medical Record Number"<br>`system` `https://dhp.uz/fhir/core/sid/pid/uz/prn/{soliq-id}/mrt` с ИНН роддома<br>`value` = внутренний идентификатор новорождённого в системе-отправителе. Передаётся вместо ПИНФЛ для мертворождённого и для живорождённого, умершего до связывания; нет ИНН - 097 не отправляется. Если документ уже был отправлен только с этим идентификатором, в следующих редакциях он остаётся первым, ПИНФЛ - вторым | 3f6c2a9e-8b1d-4c7a-9e2f-5a1b7d0c4e88 |
| Yozuv holati | Активность записи | Patient.active | `true` у новорождённого, идентифицированного по ПИНФЛ; не передаётся у новорождённого, идентифицированного только временным идентификатором | true |
| Vafot etgan | Умерший | Patient.deceased[x] | У мертворождённого или умершего новорождённого: `deceasedDateTime` = время смерти (у мертворождённого - время рождения), если оно известно, иначе `deceasedBoolean` `true`; пока ребёнок жив, не передаётся | 2026-08-16 |
| Tug'ruqxonada bo'lish davri | Пребывание в родильном доме | Composition.encounter | [Encounter](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-encounter.html) | 2026-06-01 - 2026-06-07 |
| Tibbiy karta raqami | Номер медицинской карты | [Encounter](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-encounter.html).identifier | `system` `https://dhp.uz/fhir/core/sid/doc/uz/medical-record-number`: идентификатор госпитализации, присвоенный информационной системой | 20677 |
| Davolovchi shifokor | Лечащий врач | Encounter.participant.actor | [PractitionerRole](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-practitioner-role.html) | Лечащий неонатолог |
| Hujjat shakllantirilgan sana | Дата составления документа | Composition.date | - | 2026-06-07T12:00:00+05:00 |
| Hujjatni saqlagan foydalanuvchi | Пользователь, сохранивший документ | Composition.author | PractitionerRole, или [Practitioner](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-practitioner.html), если должность неизвестна | Медсестра |
| Hujjat sarlavhasi | Заголовок документа | Composition.title | - | Form 097 - Newborn Development Medical Record |

---

### 1. Информация о матери и антенатальный анамнез

Код раздела: LOINC `57073-9` "Prenatal records".

| UZ | RU | Путь FHIR | Код | Пример значения |
|----|----|------------|------|---------------|
| Onaning JShShIRi | ПИНФЛ матери | Patient.identifier[nationalId] | `system` `https://dhp.uz/fhir/core/sid/pid/uz/ni`<br>`type` `NI` | 31234567890123 |
| Onaning F.I.Sh. | Ф.И.О. матери | Patient.name.text | - | Karimova Dilnoza Farkhodovna |
| Onaning tug'ilgan sanasi | Дата рождения матери | Patient.birthDate | - | 1992-03-12 |
| Oilaviy holati | Семейное положение | Patient.maritalStatus | `value` [UZ Core Marital Status](https://dhp.uz/fhir/core/en/ValueSet-marital-status-vs.html) | Married (`M`) |
| Manzil | Адрес | Patient.address | - | 12 Amir Temur ko'chasi |
| Millati | Национальность | Patient.extension[nationality] | `value` [UZ Core Nationality](https://dhp.uz/fhir/core/en/ValueSet-nationality-vs.html) | `44` |
| Ish joyi/kasbi | Место работы/профессия | [UZCoreSocioeconomicObservation](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-socioeconomic-observation.html).valueCodeableConcept | `code` SNOMED CT `14679004` "Occupation"<br>`value` [UZ Core Position and Profession](https://dhp.uz/fhir/core/en/ValueSet-position-and-profession-vs.html) | O'qituvchi (`2310.8`) |
| Onaning qon guruhi | Группа крови матери | Observation.valueCodeableConcept | `code` LOINC `883-9` "ABO group [Type] in Blood"<br>`value` [Blood Group](https://terminology.dhp.uz/fhir/core/ValueSet/blood-group-vs) | Blood group A (`112144000`) |
| Onaning rezus-omili | Резус-фактор матери | Observation.valueCodeableConcept | `code` LOINC `10331-7` "Rh [Type] in Blood"<br>`value` [Blood Rh](https://terminology.dhp.uz/fhir/core/ValueSet/blood-rh-vs) | RhD negative (`165746003`) |
| Otaning qon guruhi | Группа крови отца | Observation.valueCodeableConcept | `code` LOINC `883-9` "ABO group [Type] in Blood"<br>`value` [Blood Group](https://terminology.dhp.uz/fhir/core/ValueSet/blood-group-vs) | Blood group A (`112144000`) |
| Otaning rezus-omili | Резус-фактор отца | Observation.valueCodeableConcept | `code` LOINC `10331-7` "Rh [Type] in Blood"<br>`value` [Blood Rh](https://terminology.dhp.uz/fhir/core/ValueSet/blood-rh-vs) | RhD positive (`165747007`) |
| Homiladorlik soni | Число беременностей | Observation.valueInteger | `code` LOINC `11996-6` "[#] Pregnancies" | 4 |
| Tug'ruq soni | Число родов | Observation.valueInteger | `code` LOINC `11977-6` "[#] Parity" | 2 |
| Homiladorlik muddati | Срок беременности | Observation.valueQuantity | `code` LOINC `18185-9` "Gestational age" | 40 wk |
| Tug'ruqning alohida xususiyatlari | Особенности родов | Observation.valueString | `code` [Labor, Delivery and Newborn Codes](ValueSet-labor-delivery-and-newborn-code-vs.html) `chr-0035-00012` "Special features of delivery", как в Форме 111 | Spontaneous vaginal delivery, no complications |
| Tug'ruqning birinchi davri | Первый период родов | Observation.valueString | `code` SNOMED CT `364329005` "Characteristic of first stage of labor" | First stage 6 h 20 min, regular contractions, no complications |
| Tug'ruqning ikkinchi davri | Второй период родов | Observation.valueString | `code` SNOMED CT `364337002` "Characteristic of second stage of labor" | Second stage 25 min, spontaneous vaginal delivery |
| I davr davomiyligi | Длительность I периода | Observation.valueQuantity (UCUM `min`) | `code` [Labor, Delivery and Newborn Codes](ValueSet-labor-delivery-and-newborn-code-vs.html) SNOMED CT `169821004` "Duration of first stage of labor", в минутах, тот же код, что в Форме 096 | 380 min |
| II davr davomiyligi | Длительность II периода | Observation.valueQuantity (UCUM `min`) | `code` [Labor, Delivery and Newborn Codes](ValueSet-labor-delivery-and-newborn-code-vs.html) SNOMED CT `169822006` "Duration of second stage of labor", в минутах, тот же код, что в Форме 096 | 25 min |
| III davr davomiyligi | Длительность III периода | Observation.valueQuantity (UCUM `min`) | `code` [Labor, Delivery and Newborn Codes](ValueSet-labor-delivery-and-newborn-code-vs.html) SNOMED CT `169823001` "Duration of third stage of labor", в минутах, тот же код, что в Форме 096 | 10 min |
| Homiladorlik asorati | Осложнение беременности | [Condition](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-condition.html).code | ICD-10 | `O24.4` "Diabetes mellitus arising in pregnancy" |
| Amniotik suyuqlik ko'rinishi | Вид околоплодных вод | Observation.valueCodeableConcept | `code` LOINC `1887-9` "Appearance of amniotic fluid"<br>`value` [Amniotic Fluid Characteristic](ValueSet-amniotic-fluid-characteristic-vs.html), или `valueString`, если описание - свободный текст | Amniotic fluid - clear (`168090003`) |
| Onaning kuzatuvdagi muassasasi | Учреждение, где мать наблюдалась | Observation.valueBoolean; performer → [Organization](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-organization.html) | `code` [Medical and Obstetric History Codes](ValueSet-pregnancy-obstetric-history-code-vs.html) LOINC `75204-8` "Prenatal care indicator [CDC.CS]", тот же код, что в Форме 096<br>`performer` = учреждение, передаётся в этом разделе | true, Chilonzor tumani 5-son oilaviy poliklinika |
| Suvsiz davr | Безводный период | Observation.valueQuantity (UCUM `h`), или valueString, когда значение передаётся свободным текстом | `code` [Labor, Delivery and Newborn Codes](ValueSet-labor-delivery-and-newborn-code-vs.html) LOINC `106790-9` "Hours before delivery when membranes ruptured [Time]" | 6.5 h |
| Naslli anamnez (ona) | Наследственный анамнез (мать) | FamilyMemberHistory.condition.code | `relationship` v3-RoleCode `MTH` "mother"<br>`code` ICD-10 | `E14.9` "Unspecified diabetes mellitus : Without complications" |
| Naslli anamnez (ota) | Наследственный анамнез (отец) | FamilyMemberHistory.condition.code | `relationship` v3-RoleCode `FTH` "father"<br>`code` ICD-10 | `J45.9` "Asthma, unspecified" |

---

### 2. Роды

Код раздела: LOINC `57075-4` "Newborn delivery information".

| UZ | RU | Путь FHIR | Код | Пример значения |
|----|----|------------|------|---------------|
| Tug'ilgan bo'yi | Рост при рождении | Observation.valueQuantity | `code` LOINC `89269-5` "Body height Measured --at birth" | 51 cm |
| Tug'ruq o'z vaqtidami | Своевременность родов | Observation.valueCodeableConcept | `code` [Form 111 General Observation Code](ValueSet-form111-general-observation-code-vs.html) `chr-0035-00015` "Type of delivery (by term)"<br>`value` [Previous Delivery Term](ValueSet-form111-previous-delivery-term-vs.html): SNOMED CT `21243004` "Term birth of newborn" или `367494004` "Premature birth of newborn" | Term birth of newborn (`21243004`) |
| Chaqaloqning muddat holati | Срок рождения новорождённого | Observation.valueCodeableConcept | `code` [Newborn Maturity Assessment](ValueSet-newborn-maturity-assessment-code-vs.html) `chr-0126-0001` "Newborn term status assessment"<br>`value` [Newborn Term Status](ValueSet-newborn-term-status-vs.html) (SNOMED CT) | Term infant (`57891003`) |
| Hayotiylik natijasi | Исход плода | Observation.valueCodeableConcept | `code` [Form 111 General Observation Code](ValueSet-form111-general-observation-code-vs.html) `chr-0035-00013` "Live/stillbirth status"<br>`value` [Newborn Birth Condition](ValueSet-form111-newborn-birth-condition-vs.html): SNOMED CT `281050002` "Livebirth", `713202001` "Antepartum stillbirth" или `237362003` "Fetal intrapartum death" | Livebirth (`281050002`); мертворождение: см. примеры [антенатальной](Bundle-example-form-097-antepartum-stillbirth.html) и [интранатальной](Bundle-example-form-097-intrapartum-stillbirth.html) гибели |
| Chaqaloq qon guruhi | Группа крови новорождённого | Observation.valueCodeableConcept | `code` LOINC `883-9` "ABO group [Type] in Blood"<br>`value` [Blood Group](https://terminology.dhp.uz/fhir/core/ValueSet/blood-group-vs) | Blood group A (`112144000`) |
| Chaqaloq rezus-omili | Резус-фактор новорождённого | Observation.valueCodeableConcept | `code` LOINC `14908-8` "Rh [Type] in Blood from Newborn"<br>`value` [Blood Rh](https://terminology.dhp.uz/fhir/core/ValueSet/blood-rh-vs) | RhD positive (`165747007`) |
| Bosh aylanasi | Окружность головы | Observation.valueQuantity | `code` LOINC `9843-4` "Head Occipital-frontal circumference" | 34 cm |
| Ko'krak aylanasi | Окружность груди | Observation.valueQuantity | `code` [Newborn Birth And Anthropometry](ValueSet-newborn-birth-and-anthropometry-code-vs.html): SNOMED CT `248366000` "Chest circumference" | 33 cm |
| Nafas olish belgisi | Признак дыхания | Observation.valueBoolean | `code` [Newborn Signs of Life](ValueSet-newborn-signs-of-life-vs.html) `chr-0127-0001` "Presence of respiration" | true |
| Yurak urishi belgisi | Признак сердцебиения | Observation.valueBoolean | `code` [Newborn Signs of Life](ValueSet-newborn-signs-of-life-vs.html) `chr-0127-0002` "Presence of heartbeat" | true |
| Kindik tomirlari pulsatsiyasi | Пульсация пуповины | Observation.valueBoolean | `code` [Newborn Signs of Life](ValueSet-newborn-signs-of-life-vs.html) `chr-0127-0003` "Presence of umbilical cord pulsation" | true |
| Ixtiyorsiz mushak qisqarishi | Непроизвольное сокращение мышц | Observation.valueBoolean | `code` [Newborn Signs of Life](ValueSet-newborn-signs-of-life-vs.html) `chr-0127-0004` "Presence of involuntary muscle movement" | true |
| Gonoblennoreya profilaktikasi | Профилактика гонобленореи | Procedure.code; occurrenceDateTime; note | [Newborn Eye Prophylaxis Code](ValueSet-newborn-eye-prophylaxis-code-vs.html) `chr-0085-0001` "Neonatal ocular prophylaxis against gonococcal ophthalmia" | 2026-06-01T14:40:00+05:00 |
| Apgar bali (1-daqiqa) | Оценка по Апгар (1 мин) | Observation.valueInteger | `code` LOINC `9272-6` "1 minute Apgar Score" | 8 |
| Apgar bali (5-daqiqa) | Оценка по Апгар (5 мин) | Не передаётся | DMED передаёт только итоговую оценку на 1-й минуте. Не передавайте оценку на 5-й минуте и компоненты Апгар, которых нет в DMED | - |
| Jismoniy yetuklik (Ballard) | Физическая зрелость (Баллард) | Observation.component.valueCodeableConcept | `code` [Newborn Maturity Assessment](ValueSet-newborn-maturity-assessment-code-vs.html) `chr-0126-0007` "Newborn physical maturity assessment"<br>`value` ValueSet шкалы Балларда, например [Skin](ValueSet-ballard-skin-maturity-vs.html) и [Lanugo](ValueSet-ballard-lanugo-maturity-vs.html) | 1: smooth pink, visible veins |
| Neyromushak yetuklik (Ballard) | Нейромышечная зрелость (Баллард) | Observation.valueCodeableConcept + component | `code` [Newborn Maturity Assessment](ValueSet-newborn-maturity-assessment-code-vs.html) `chr-0126-0010` "Newborn neuromuscular maturity assessment"<br>`value` [Ballard Neuromuscular Score](ValueSet-ballard-neuromuscular-score-vs.html)<br>`component.code` [Form 097 Observation Codes](ValueSet-form-097-observation-code-vs.html) `ballard-square-window` "Square window (wrist)", `ballard-arm-recoil`, `ballard-popliteal-angle` | `chr-0118-0003` |

---

### 3. Первичный осмотр новорождённого

Код раздела: LOINC `29545-1` "Physical findings note".

Находки «да/нет» кодируются HL7 [v2-0532](https://terminology.hl7.org/CodeSystem-v2-0532.html) `Y` "Yes" или `N` "No". Если в SNOMED CT есть точное понятие, ValueSet использует его вместо локального кода; узбекские и русские названия приведены в [Form 097 SNOMED CT Displays](CodeSystem-form-097-snomed-supplement-cs.html).

| UZ | RU | Путь FHIR | Код | Пример значения |
|----|----|------------|------|---------------|
| Umumiy ko'rinishi | Общий вид новорождённого | Observation.valueCodeableConcept | `code` [Newborn Physical Examination](ValueSet-newborn-physical-examination-code-vs.html) `chr-0123-0001` "General appearance of newborn"<br>`value` [Satisfactory Status](ValueSet-satisfactory-status-vs.html) | Patient's condition satisfactory (`162669003`) |
| Teri rangi | Цвет кожных покровов | Observation.valueCodeableConcept | `code` LOINC `39107-8` "Color of Skin"<br>`value` [Newborn Skin Color Detailed](ValueSet-newborn-skin-color-detailed-vs.html) | Pink skin (`304230005`) |
| Sianoz mavjudligi | Наличие цианоза | Observation.valueBoolean | `code` SNOMED CT `3415004` "Cyanosis" | false |
| Kindik qoldig'i holati | Состояние остатка пуповины | Observation.valueCodeableConcept | `code` [Newborn Physical Examination](ValueSet-newborn-physical-examination-code-vs.html) `chr-0123-0004` "Umbilical stump status"<br>`value` [Satisfactory Status](ValueSet-satisfactory-status-vs.html) | Patient's condition satisfactory (`162669003`) |
| Nevrologik holat | Неврологический статус | Observation.valueCodeableConcept | `code` [Newborn Physical Examination](ValueSet-newborn-physical-examination-code-vs.html) `chr-0123-0014` "Neurological status"<br>`value` [Normal/Abnormal Status](ValueSet-normal-abnormal-status-vs.html) | Normal (`17621005`) |
| Kichik liqildoq o'lchami | Размер малого родничка | Observation.valueQuantity | `code` [Newborn Physical Examination](ValueSet-newborn-physical-examination-code-vs.html) `chr-0123-0019` "Fontanelle size" | 1 cm |
| Katta liqildoq o'lchami | Размер большого родничка | Observation.valueQuantity | `code` [Newborn Physical Examination](ValueSet-newborn-physical-examination-code-vs.html) `chr-0123-0019` "Fontanelle size" | 2.5 cm |
| Ko'zlar holati | Положение глаз | Observation.valueString | `code` [Form 097 Observation Codes](ValueSet-form-097-observation-code-vs.html) `eye-position` "Eye position" | Symmetric, no deviation or nystagmus |
| Ko'z shakli | Форма глаз | Observation.valueCodeableConcept | `code` [Newborn Physical Examination](ValueSet-newborn-physical-examination-code-vs.html) `chr-0123-0013` "Eye shape"<br>`value` [Eyelid Shape](ValueSet-eyelid-shape-vs.html) | `chr-0097-0001` |
| Nafas olish sur'ati | Частота дыхания | Observation.valueQuantity | `code` LOINC `9279-1` "Respiratory rate" | 40 /min |
| Yurak urish sur'ati | Частота сердечных сокращений | Observation.valueQuantity | `code` LOINC `8867-4` "Heart rate" | 140 /min |
| Silverman shkalasi | Шкала Сильвермана | Observation.valueInteger + component | `code` [Newborn Physical Examination](ValueSet-newborn-physical-examination-code-vs.html) `chr-0123-0034` "Total Silverman respiratory score"<br>`component.code` [Form 097 Observation Codes](ValueSet-form-097-observation-code-vs.html) `silverman-severity` "Silverman respiratory distress severity"<br>`value` [Silverman Respiratory Severity](ValueSet-silverman-respiratory-severity-vs.html) | 0 (`chr-0100-0001`) |
| Yurak chegaralari, shovqinlar, ritmi | Границы, шумы, ритм сердца | Observation.component | `code` [Newborn Physical Examination](ValueSet-newborn-physical-examination-code-vs.html) `chr-0123-0029` "Cardiac examination"<br>`component.code` [Cardiac Examination Aspect](ValueSet-cardiac-examination-aspect-vs.html)<br>`value` [Normal/Abnormal Status](ValueSet-normal-abnormal-status-vs.html) | Normal (`17621005`) |
| Qorin holati | Состояние живота | Observation.valueCodeableConcept | `code` [Newborn Physical Examination](ValueSet-newborn-physical-examination-code-vs.html) `chr-0123-0028` "Abdominal condition"<br>`value` [Normal/Abnormal Status](ValueSet-normal-abnormal-status-vs.html) | Normal (`17621005`) |
| Jigar o'lchami | Размер печени | Observation.valueCodeableConcept | `code` [Newborn Physical Examination](ValueSet-newborn-physical-examination-code-vs.html) `chr-0123-0023` "Liver size"<br>`value` [Normal/Abnormal Status](ValueSet-normal-abnormal-status-vs.html) | Normal (`17621005`) |
| Taloq o'lchami | Размер селезёнки | Observation.valueCodeableConcept | `code` [Newborn Physical Examination](ValueSet-newborn-physical-examination-code-vs.html) `chr-0123-0024` "Spleen condition"<br>`value` [Normal/Abnormal Status](ValueSet-normal-abnormal-status-vs.html) | Normal (`17621005`) |
| Tashqi jinsiy a'zolar holati | Состояние наружных половых органов | Observation.valueCodeableConcept | `code` [Newborn Physical Examination](ValueSet-newborn-physical-examination-code-vs.html) `chr-0123-0015` "External genitalia condition"<br>`value` [External Genital Pattern](ValueSet-external-genital-pattern-vs.html) | `chr-0103-0001` |
| Chanoq-son bo'g'imlari holati | Состояние тазобедренных суставов | Observation.valueCodeableConcept | `code` [Newborn Physical Examination](ValueSet-newborn-physical-examination-code-vs.html) `chr-0123-0025` "Hip joint condition"<br>`value` [Normal/Abnormal Status](ValueSet-normal-abnormal-status-vs.html) | Normal (`17621005`) |
| Ko'rik xulosasi | Заключение осмотра | Observation.valueString | `code` [Newborn Physical Examination](ValueSet-newborn-physical-examination-code-vs.html) `chr-0123-0006` "Newborn examination conclusion" | Healthy term newborn; no abnormalities detected on initial examination |
| Taxminiy tashxis | Предварительный диагноз | Condition.code | ICD-10 | `P59.9` "Neonatal jaundice, unspecified" |

---

### 4. Вскармливание и контакт кожа к коже

Код раздела: LOINC `61144-2` "Diet and nutrition Narrative".

| UZ | RU | Путь FHIR | Код | Пример значения |
|----|----|------------|------|---------------|
| Teri-teriga kontakt vaqti | Время контакта кожа к коже | Observation.valueQuantity | `code` [Newborn Birth and Anthropometry](ValueSet-newborn-birth-and-anthropometry-code-vs.html) `chr-0122-0004` "Skin-to-skin contact between mother and newborn" | 5 min |
| Teri-teriga kontakt davomiyligi | Продолжительность контакта кожа к коже | Observation.valueQuantity | `code` [Newborn Birth and Anthropometry](ValueSet-newborn-birth-and-anthropometry-code-vs.html) `chr-0122-0003` "Duration of skin-to-skin contact" | 40 min |
| Ko'krakka berilgan vaqt | Время первого прикладывания к груди | Observation.valueCodeableConcept | `code` [Newborn Birth and Anthropometry](ValueSet-newborn-birth-and-anthropometry-code-vs.html) `chr-0122-0001` "Time to first breastfeeding"<br>`value` [Breastfeeding Initiation Time](ValueSet-breastfeeding-initiation-time-vs.html) | Within 30-60 minutes (`chr-0105-0001`) |

---

### 5. Ежедневное наблюдение за новорождённым (дни 0-6)

Код раздела: LOINC `8716-3` "Vital signs note".

Каждый день - одно Observation с кодом [Newborn Daily Observation Component](ValueSet-newborn-daily-observation-component-vs.html) `daily-observation-panel` "Daily newborn observation panel", по одному component на поле.

| UZ | RU | Путь FHIR | Код | Пример значения |
|----|----|------------|------|---------------|
| Teri | Кожа | Observation.component.valueString | `code` [Daily Observation Component](ValueSet-newborn-daily-observation-component-vs.html): SNOMED CT `106076001` "Skin finding" | Pink, clean, no rash |
| Ko'zlar, shilliq qavatlar | Глаза, слизистые оболочки | Observation.component.valueString | `code` [Daily Observation Component](ValueSet-newborn-daily-observation-component-vs.html): SNOMED CT `118235002` "Eye / vision finding" | Eyes clean, mucous membranes pink and moist |
| Nafas yetishmovchiligi | Дыхательная недостаточность | Observation.component.valueString | `code` [Daily Observation Component](ValueSet-newborn-daily-observation-component-vs.html): SNOMED CT `271825005` "Respiratory distress" | No signs of respiratory distress |
| Tana vazni | Масса тела | Observation.component.valueQuantity | `code` [Daily Observation Component](ValueSet-newborn-daily-observation-component-vs.html): LOINC `3141-9` "Body weight Measured" | 3200 g |
| Tana harorati | Температура тела | Observation.component.valueQuantity | `code` [Daily Observation Component](ValueSet-newborn-daily-observation-component-vs.html): LOINC `8310-5` "Body temperature" | 36.8 °C |
| Emizish turi | Тип вскармливания | Observation.component.valueCodeableConcept | `code` [Daily Observation Component](ValueSet-newborn-daily-observation-component-vs.html): LOINC `63895-7` "Breastfeeding status"<br>`value` [Infant Feeding Type](ValueSet-infant-feeding-type-vs.html) (SNOMED CT; искусственное вскармливание остаётся локальным кодом) | Exclusively breastfed (`1145307003`) |
| Ovqatlanishni o'zlashtirish | Переносимость кормления | Observation.component.valueString | `code` [Daily Observation Component](ValueSet-newborn-daily-observation-component-vs.html): `chr-0125-0003` "Feeding tolerance" | Tolerating feeds well |
| Ich ketishi | Диарея | Observation.component.valueCodeableConcept | `code` [Daily Observation Component](ValueSet-newborn-daily-observation-component-vs.html): SNOMED CT `62315008` "Diarrhea"<br>`value` HL7 v2-0532 `Y` "Yes" / `N` "No" | No (`N`) |
| Siydik chiqarish chastotasi | Частота мочеиспускания | Observation.component.valueInteger | `code` [Daily Observation Component](ValueSet-newborn-daily-observation-component-vs.html): SNOMED CT `300471006` "Finding of frequency of urination" | 6 |
| Kindik ajralish vaqti | Время отделения пуповины | Observation.component.valueDateTime | `code` [Daily Observation Component](ValueSet-newborn-daily-observation-component-vs.html): SNOMED CT `772131003` "Umbilical cord stump separated" | 2026-06-01 |
| Kindik yarasi holati | Состояние пупочной ранки | Observation.component.valueString | `code` [Daily Observation Component](ValueSet-newborn-daily-observation-component-vs.html): SNOMED CT `249229001` "Finding of umbilical stump" | Clean and dry, no discharge |

---

### 6. Ежедневный осмотр врача (дни 0-6)

Код раздела: LOINC `8648-8` "Hospital course note".

Каждый день - одно Observation с кодом [Newborn Daily Monitoring](ValueSet-newborn-daily-monitoring-code-vs.html) `chr-0125-0014` "Newborn daily review panel", по одному component на поле.

| UZ | RU | Путь FHIR | Код | Пример значения |
|----|----|------------|------|---------------|
| Umumiy holati | Общее состояние новорождённого | Observation.component.valueCodeableConcept | `code` [Newborn Daily Monitoring](ValueSet-newborn-daily-monitoring-code-vs.html) `chr-0125-0009` "General condition of newborn"<br>`value` SNOMED CT `162669003` "Patient's condition satisfactory" или `162667001` "Patient's condition poor", per the Form 111 [general condition ConceptMap](ConceptMap-dmed-form-111-general-condition-cm.html) | Patient's condition satisfactory (`162669003`) |
| Faollik darajasi | Уровень активности | Observation.component.valueCodeableConcept | `code` [Newborn Daily Monitoring](ValueSet-newborn-daily-monitoring-code-vs.html) `chr-0125-0013` "Activity level"<br>`value` [Newborn Activity Level](ValueSet-newborn-activity-level-vs.html) | `chr-0115-0002` |
| Reflekslar holati | Состояние рефлексов | Observation.component.valueCodeableConcept | `code` [Newborn Daily Monitoring](ValueSet-newborn-daily-monitoring-code-vs.html) `chr-0125-0004` "Reflex status"<br>`value` [Primitive Reflex Type](ValueSet-primitive-reflex-type-vs.html) | Sucking reflex (`45596005`) |
| Mushak tonusi | Мышечный тонус | Observation.component.valueCodeableConcept | `code` [Newborn Daily Monitoring](ValueSet-newborn-daily-monitoring-code-vs.html) `chr-0125-0005` "Muscle tone"<br>`value` [Muscle Tone Status](ValueSet-muscle-tone-status-vs.html) (SNOMED CT) | Normal tone in skeletal muscle (`827065006`) |
| Teri rangi | Цвет кожи | Observation.component.valueCodeableConcept | `code` LOINC `39107-8` "Color of Skin"<br>`value` [Newborn Skin Color Detailed](ValueSet-newborn-skin-color-detailed-vs.html) | Normal color (`chr-0117-0001`) |
| Nafas olish holati | Состояние дыхания | Observation.component.valueString | `code` [Newborn Daily Monitoring](ValueSet-newborn-daily-monitoring-code-vs.html) `chr-0125-0012` "Respiratory condition" | Breathing regular, no distress |
| Yurak-qon tomir tizimi holati | Состояние сердечно-сосудистой системы | Observation.component.valueString | `code` [Newborn Daily Monitoring](ValueSet-newborn-daily-monitoring-code-vs.html) `chr-0125-0010` "Cardiovascular system condition" | Heart sounds clear and rhythmic |
| Tana harorati | Температура тела | Observation.component.valueQuantity | `code` LOINC `8310-5` "Body temperature" | 37.0 °C |
| Qorin bo'shlig'i a'zolari holati | Состояние органов брюшной полости | Observation.component.valueString | `code` [Newborn Daily Monitoring](ValueSet-newborn-daily-monitoring-code-vs.html) `chr-0125-0002` "Abdominal organ condition" | Abdomen soft, not distended |
| Siydik va najas holati | Состояние мочеиспускания и стула | Observation.component.valueString | `code` [Newborn Daily Monitoring](ValueSet-newborn-daily-monitoring-code-vs.html) `chr-0125-0007` "Urination and stool status" | Urine and stool normal |
| Laborator tekshiruvlar | Лабораторные исследования | Observation.component.valueString | `code` LOINC `26436-6` "Laboratory studies (set)" | Complete blood count within normal limits |

---

### 7. Динамика массы тела

Код раздела: локальный [Form 097 section codes](ValueSet-form-097-section-vs.html) `weight-dynamics`.

| UZ | RU | Путь FHIR | Код | Пример значения |
|----|----|------------|------|---------------|
| Tug'ilishdagi vazn | Вес при рождении | Observation.valueQuantity | `code` LOINC `8339-4` "Birth weight Measured" | 3200 g |
| Kunlik vazn (1-10 kun) | Ежедневный вес (день 1-10) | Observation.valueQuantity | `code` LOINC `3141-9` "Body weight Measured" + `29463-7` "Body weight" | 3050-3200 g |

---

### 8. Профилактика и иммунизация

Код раздела: LOINC `11369-6` "History of Immunization note".

| UZ | RU | Путь FHIR | Код | Пример значения |
|----|----|------------|------|---------------|
| Gemorragik sindrom profilaktikasi | Профилактика геморрагического синдрома | MedicationAdministration.medication → Medication.code | [UZ Core Medication Classification](https://dhp.uz/fhir/core/en/ValueSet-medication-classification-vs.html): INN `008052` "phytomenadione" | 1 mg |
| Gepatit B emlash | Вакцинация против гепатита B | Immunization.vaccineCode | [UZ Core Vaccine Code](https://dhp.uz/fhir/core/en/ValueSet-vaccine-code-vs.html): CVX `08` "Hep B, adolescent or pediatric" | 0.5 mL |
| Sil (BCG) emlash | Вакцинация БЦЖ | Immunization.vaccineCode | [UZ Core Vaccine Code](https://dhp.uz/fhir/core/en/ValueSet-vaccine-code-vs.html): CVX `19` "BCG" | 0.05 mL |

---

### 9. Скрининг

Код раздела: локальный [Form 097 section codes](ValueSet-form-097-section-vs.html) `screening`.

| UZ | RU | Путь FHIR | Код | Пример значения |
|----|----|------------|------|---------------|
| Audiologik skrining | Аудиологический скрининг | Observation.valueString | `code` [Newborn Care and Feeding](ValueSet-newborn-care-and-feeding-code-vs.html) `chr-0124-0003` "Neonatal audiological screening" | Pass |
| Tug'ma gipotireoz skriningi | Скрининг на врождённый гипотиреоз | Observation.valueString | `code` [Newborn Care and Feeding](ValueSet-newborn-care-and-feeding-code-vs.html) `chr-0124-0004` "Neonatal screening for congenital hypothyroidism" | Normal (negative) |

---

### 10. Выписка, перевод или смерть

Код раздела: LOINC `8650-4` "Hospital discharge disposition note".

| UZ | RU | Путь FHIR | Код | Пример значения |
|----|----|------------|------|---------------|
| Chiqarishdagi umumiy holati | Общее состояние при выписке | Observation.valueCodeableConcept | `code` [Newborn Daily Monitoring](ValueSet-newborn-daily-monitoring-code-vs.html) `chr-0125-0009` "General condition of newborn"<br>`value` SNOMED CT `162669003` "Patient's condition satisfactory" или `162667001` "Patient's condition poor", per the Form 111 [general condition ConceptMap](ConceptMap-dmed-form-111-general-condition-cm.html) | Patient's condition satisfactory (`162669003`) |
| Chiqarish tashxisi | Диагноз при выписке | Condition.code | ICD-10 | `Z38.0` "Singleton, born in hospital" |
| Tavsiyalar | Рекомендации | Observation.valueString | `code` [Form 097 Observation Codes](ValueSet-form-097-observation-code-vs.html) `discharge-recommendations` "Recommendations at discharge" | Routine follow-up with district pediatrician within 3 days of discharge |
| Chiqarilgan yoki o'tkazilgan sana | Дата выписки или перевода | Encounter.actualPeriod.end | - | 2026-06-07T10:00:00+05:00 |
| Chiqarish natijasi | Исход (выписка, перевод, смерть) | Encounter.admission.dischargeDisposition | [Form 096 Hospitalization Outcome](ValueSet-form-096-hospitalization-outcome-vs.html), как в Форме 096 | Discharged (`mserv-0004-00004`) |
| O'tkazilgan muassasa | Учреждение перевода | Encounter.admission.destination → Organization | Organization | - |
| Vafot etdi | Умер | Observation.valueDateTime | `code` [Labor, Delivery and Newborn Codes](ValueSet-labor-delivery-and-newborn-code-vs.html) LOINC `81956-5` "Date and time of death [TimeStamp]", как в Форме 096<br>`value` = дата и время смерти. Patient новорождённого также передаёт смерть в `deceased[x]` (см. «Информация о документе»). Мертворождение - исход плода `chr-0035-00013` (раздел 2) | 2026-06-03T04:20:00+05:00 |
| Hamshiradan onaga topshirish | Передача от медсестры матери | [Provenance](https://hl7.org/fhir/R5/provenance.html).agent | `performer` медсестра, `custodian` мать | - |
| Shifokor imzosi | Подпись врача | Provenance.signature | - | - |
| Muassasalar orasida o'tkazish | Перевод между учреждениями | Provenance.agent | `informant` медсестра, `custodian` принимающая организация | - |

---

### 11. Ответственные лица

Код раздела: локальный [Form 097 section codes](ValueSet-form-097-section-vs.html) `responsible-persons`.

| UZ | RU | Путь FHIR | Код | Пример значения |
|----|----|------------|------|---------------|
| Davolovchi shifokor | Лечащий врач | PractitionerRole | `code` [Position and Profession](https://dhp.uz/fhir/core/en/ValueSet-position-and-profession-vs.html) | Vrach neonatolog (`2212.71`) |
| Hamshira | Медсестра | PractitionerRole | `code` [Position and Profession](https://dhp.uz/fhir/core/en/ValueSet-position-and-profession-vs.html) | Yetakchi hamshira (`3221.1`) |

---

### Структура Bundle

Документ Формы 097 структурирован как FHIR Bundle, содержащий Composition [Form097NewbornDevelopmentComposition](StructureDefinition-form-097-newborn-development-composition.html):

```
Bundle (document)
├── Composition (Form097NewbornDevelopmentComposition)
├── Patient (новорождённый)
├── Patient[] (мать, отец)
├── RelatedPerson[] (мать, отец - как законные представители новорождённого)
├── Organization[] (родильный дом, учреждение, где мать наблюдалась)
├── Location (палата)
├── Encounter (пребывание новорождённого от родов до выписки; роды матери)
├── Practitioner[] / PractitionerRole[] (врач, медсестра)
├── Condition[] (осложнение беременности, родовая травма, предварительный и выписной диагноз)
├── Observation[] (антенатальный анамнез, роды, шкала Апгар, зрелость по Балларду, первичный осмотр, вскармливание, ежедневное наблюдение, врачебный осмотр, динамика массы тела, скрининг, выписка)
├── Procedure[] (процедуры, связанные с родами, профилактика гонобленореи)
├── Medication[] / MedicationAdministration[] (профилактика геморрагического синдрома)
├── Immunization[] (гепатит B, БЦЖ)
├── FamilyMemberHistory[] (наследственный анамнез матери и отца)
└── Provenance[] (передача от медсестры матери, подпись врача, перевод между учреждениями, свидетельство о рождении)
```
