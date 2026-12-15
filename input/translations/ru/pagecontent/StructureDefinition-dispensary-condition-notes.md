> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Быстрый старт {#quick-start}

Типовые операции API для этого профиля. Запросы требуют токен доступа JWT - см. [Безопасность и аутентификация](https://dhp.uz/fhir/core/ru/api-access.html#security). `[base]` - [базовый URL FHIR-сервера](https://dhp.uz/fhir/core/ru/api-access.html#endpoints); `|` отделяет систему кодов от значения и должен кодироваться в URL как `%7C`.

**Чтение состояния по серверному id и его предыдущих версий**

```
GET [base]/Condition/[id]
GET [base]/Condition/[id]/_history
```

**Поиск**

```
GET [base]/Condition?patient=Patient/[id]&_profile=https://dhp.uz/fhir/integrations/StructureDefinition/dispensary-condition
GET [base]/Condition?patient=Patient/[id]&code=http://hl7.org/fhir/sid/icd-10|I21.9
GET [base]/Condition?patient=Patient/[id]&clinical-status=active
GET [base]/EpisodeOfCare?patient=Patient/[id]&status=active
```

Первый запрос возвращает диспансерные диагнозы пациента, второй проверяет наличие одного диагноза. Последний запрос возвращает активные эпизоды помощи пациента; диспансерное наблюдение ссылается на свой диагноз в `diagnosis.condition`.

У Condition нет параметра поиска по расширениям течения и эпизодичности; читайте их из найденных состояний.

**Создание состояния**

```
POST [base]/Condition
{
  "resourceType": "Condition",
  "meta": { "profile": [ "https://dhp.uz/fhir/integrations/StructureDefinition/dispensary-condition" ] },
  "extension": [ { "url": "http://hl7.org/fhir/StructureDefinition/condition-diseaseCourse",
                   "valueCodeableConcept": { ... } } ],
  "clinicalStatus": { ... },
  "code": { "coding": [ { "system": "http://hl7.org/fhir/sid/icd-10", "code": "I21.9" } ] },
  "subject": { "reference": "Patient/[id]" },
  ...
}
```

**Обновление состояния** (например, когда заболевание переходит в ремиссию)

```
PUT [base]/Condition/[id]
If-Match: W/"2"   # the ETag from your last read; 412 if it changed since
{
  "resourceType": "Condition",
  "id": "[id]",
  "meta": { "profile": [ "https://dhp.uz/fhir/integrations/StructureDefinition/dispensary-condition" ] },
  "clinicalStatus": { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/condition-clinical",
                                    "code": "remission" } ] },
  ...
}
```

Полный список поддерживаемых параметров поиска приведён в [CapabilityStatement](https://dhp.uz/fhir/core/ru/CapabilityStatement-DHPCapabilityStatement.html#Condition1-15).

### Связанные разделы

- [UZ Core Condition](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-condition.html) &middot; [UZ Core EpisodeOfCare](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-episodeofcare.html)
- [condition-diseaseCourse](https://hl7.org/fhir/extensions/StructureDefinition-condition-diseaseCourse.html) &middot; [Dispensary Disease Episodicity](StructureDefinition-dispensary-disease-episodicity.html) &middot; [ConceptMap DMED - DHP](ConceptMap-dmed-dispensary-disease-nature-to-dhp.html)
- [Must Support](https://dhp.uz/fhir/core/ru/must-support.html) &middot; [Общие рекомендации](https://dhp.uz/fhir/core/ru/general-guidance.html)
