> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

Dispensary Condition - это диагноз, по которому пациент взят на диспансерный учёт. Это [UZ Core Condition](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-condition.html), на который ссылается [EpisodeOfCare](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-episodeofcare.html) диспансерного наблюдения в `diagnosis.condition` с ролью диагноза `final`. Характер заболевания, который DMED передаёт в `disease_nature`, попадает в одно из двух расширений: острое и подострое - это течение заболевания, оно передаётся в расширении HL7 [condition-diseaseCourse](https://hl7.org/fhir/extensions/StructureDefinition-condition-diseaseCourse.html), а выявленное впервые в жизни или впервые в текущем году - в расширении [Dispensary Disease Episodicity](StructureDefinition-dispensary-disease-episodicity.html). Оба используют SNOMED CT, где в нём есть такое понятие, и только «впервые в текущем году» сохраняет локальный код `chr-0128-0005`. Если `disease_nature` равно `unspecified`, ни одно из расширений не передаётся. [ConceptMap DMED - DHP](ConceptMap-dmed-dispensary-disease-nature-to-dhp.html) даёт код для каждого значения DMED.

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](https://dhp.uz/fhir/core/ru/must-support.html)) - не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый Dispensary Condition должен содержать

Каждое состояние должно содержать клинический статус (`clinicalStatus`) и пациента (`subject`).

#### Каждый Dispensary Condition должен поддерживать

- течение заболевания (`condition-diseaseCourse`: острое / подострое);
- выявлено ли заболевание впервые в жизни пациента или впервые в текущем году (`dispensary-disease-episodicity`);
- клинический статус (active / recurrence / relapse / inactive / remission / resolved) и статус верификации диагноза;
- диагноз (`code`, код МКБ-10), его тяжесть, локализацию и тип диагноза;
- пациента (`subject`) и обращение, в котором поставлен диагноз (`encounter`);
- когда заболевание началось и закончилось (`onset[x]`, `abatement[x]`) и когда оно записано (`recordedDate`);
- кто участвовал в записи диагноза (`participant`), и примечания (`note`).

### Сборка JSON, шаг за шагом

Примеры ниже идут от наименьшего валидного состояния к состоянию с каждым из расширений. Каждый из них проходит валидацию по этому профилю. Полные эталонные экземпляры - [острый инфаркт миокарда](Condition-example-dispensary-condition.html), [гипертензия, впервые выявленная в этом году](Condition-example-dispensary-condition-first-this-year.html) и [EpisodeOfCare диспансерного наблюдения](EpisodeOfCare-example-dispensary-episode-of-care.html), который ссылается на первый из них.

#### Наименьший Dispensary Condition

Базовый ресурс требует `clinicalStatus` и `subject`, и каждый ресурс указывает свой профиль в `meta.profile`. Состояние, которое DMED передал с `disease_nature` = `unspecified`, выглядит так:

```json
{
  "resourceType": "Condition",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/dispensary-condition"] },
  "clinicalStatus": { "coding": [ {
    "system": "http://terminology.hl7.org/CodeSystem/condition-clinical",
    "code": "active"
  } ] },
  "code": { "coding": [ { "system": "http://hl7.org/fhir/sid/icd-10", "code": "I21.9" } ] },
  "subject": { "reference": "Patient/[id]" },
  "recordedDate": "2026-06-17"
}
```

#### Острое или подострое заболевание

Острое и подострое - это течение заболевания, поэтому они передаются в расширении HL7 `condition-diseaseCourse` кодом SNOMED CT: `424124008` для острого и `19939008` для подострого.

```json
{
  "resourceType": "Condition",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/dispensary-condition"] },
  "extension": [ {
    "url": "http://hl7.org/fhir/StructureDefinition/condition-diseaseCourse",
    "valueCodeableConcept": { "coding": [ { "system": "http://snomed.info/sct", "code": "424124008" } ] }
  } ],
  "clinicalStatus": { "coding": [ {
    "system": "http://terminology.hl7.org/CodeSystem/condition-clinical",
    "code": "active"
  } ] },
  "code": { "coding": [ { "system": "http://hl7.org/fhir/sid/icd-10", "code": "I21.9" } ] },
  "subject": { "reference": "Patient/[id]" },
  "recordedDate": "2026-06-17"
}
```

#### Впервые выявленное заболевание

Заболевание, впервые выявленное в жизни пациента, передаётся в расширении Dispensary Disease Episodicity кодом SNOMED CT `255217005`. В SNOMED CT нет понятия для текущего года, поэтому заболевание, впервые выявленное в этом году, сохраняет локальный код `chr-0128-0005`:

```json
{
  "resourceType": "Condition",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/dispensary-condition"] },
  "extension": [ {
    "url": "https://dhp.uz/fhir/integrations/StructureDefinition/dispensary-disease-episodicity",
    "valueCodeableConcept": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/dispensary-disease-nature-cs",
      "code": "chr-0128-0005"
    } ] }
  } ],
  "clinicalStatus": { "coding": [ {
    "system": "http://terminology.hl7.org/CodeSystem/condition-clinical",
    "code": "active"
  } ] },
  "code": { "coding": [ { "system": "http://hl7.org/fhir/sid/icd-10", "code": "I10" } ] },
  "subject": { "reference": "Patient/[id]" },
  "recordedDate": "2026-09-02"
}
```

Примеры вызовов API см. в разделе [Быстрый старт](#quick-start) внизу этой страницы.
