> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Быстрый старт {#quick-start}

Типичные API-взаимодействия для данного профиля. Запросы требуют JWT-токена доступа - см. [Безопасность и аутентификация](https://dhp.uz/fhir/core/ru/api-access.html#security). `[base]` - это [базовый URL FHIR-сервера](https://dhp.uz/fhir/core/ru/api-access.html#endpoints); `|` отделяет кодовую систему от значения и должен быть URL-кодирован как `%7C`.

**Чтение результата по серверному id**

```
GET [base]/Observation/[id]
```

**Поиск**

```
GET [base]/Observation?identifier=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-result%7C[value]
GET [base]/Observation?specimen=Specimen/[id]
GET [base]/Observation?subject=Location/[id]&component-code=https://terminology.dhp.uz/fhir/integrations/CodeSystem/sanitary-lab-indicator-cs%7Csanind-0001-00413
GET [base]/Observation?based-on=ServiceRequest/[id]
```

**Создание результата**

```
POST [base]/Observation
```

**Привязка результата к Location и добавление уровня оповещения** (менеджер PHR после поступления результата)

```
PUT [base]/Observation/[id]
If-Match: W/"2"
```

При обновлении укажите в `If-Match` версию, полученную от сервера. Полный список поддерживаемых параметров поиска приведён в [CapabilityStatement](https://dhp.uz/fhir/core/ru/CapabilityStatement-DHPCapabilityStatement.html#Observation1-9).

### Связанные разделы

- [UZ Core Observation](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-observation.html) &middot; [UZ Core Location](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-location.html)
- [Sanitary Laboratory ServiceRequest](StructureDefinition-sanitary-lab-servicerequest.html) &middot; [Sanitary Laboratory Specimen](StructureDefinition-sanitary-lab-specimen.html) &middot; [Sanitary Laboratory DiagnosticReport](StructureDefinition-sanitary-lab-diagnosticreport.html)
- [Sanitary laboratory indicator](ValueSet-sanitary-lab-indicator-vs.html) &middot; [Sanitary research types](ValueSet-sanitary-research-type-vs.html) &middot; [Статус соответствия в интерпретацию](ConceptMap-sanitary-lab-compliance-status-to-interpretation.html) &middot; [Номер результата санитарной лаборатории](NamingSystem-sanitary-lab-result-number-system.html)
