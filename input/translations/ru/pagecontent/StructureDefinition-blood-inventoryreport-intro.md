> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

Blood InventoryReport описывает остатки и утилизацию крови по местам хранения на основе [UZ Core InventoryReport](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-inventoryreport.html). См. [Служба крови](blood-service.html#stock).

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](https://dhp.uz/fhir/core/ru/must-support.html)) - не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый Blood InventoryReport должен содержать

Статус, вид подсчёта, дату и хотя бы один список с местом хранения и состоянием. Каждая строка содержит количество, а также тип продукта для snapshot или ссылку на товар или продукт крови для difference. Для difference обязательны тип и причина операции; для snapshot они не заполняются.

#### Каждый Blood InventoryReport должен поддерживать

- отправителя и отчётный период;
- место хранения, состояние и время подсчёта в списке;
- категорию, количество и тип продукта или ссылку в каждой строке;
- примечания, а для difference - тип и причину операции.

### Сборка JSON, шаг за шагом

Для snapshot укажите тип продукта в `item.concept`; при утилизации укажите конкретную утилизируемую единицу как InventoryItem или BiologicallyDerivedProduct в `item.reference`. Чтобы передать один и тот же запас и в мешках, и в литрах, отправьте два списка, один в мешках и другой в литрах; оба описывают один запас, поэтому не складывайте их. Строки с нулевым количеством не передаются.

Родительский профиль UZ Core не допускает прямую ссылку на PractitionerRole в `reporter`. Укажите роль в стандартном расширении [alternate-reference](http://hl7.org/fhir/extensions/StructureDefinition-alternate-reference.html) на `reporter`, при необходимости вместе с прямой ссылкой на того же Practitioner. Добавление PractitionerRole в `reporter` отслеживается в HL7 как [FHIR-60038](https://jira.hl7.org/browse/FHIR-60038).

Полные эталонные экземпляры - [остаток](InventoryReport-example-blood-inventory-snapshot.html) и [утилизация](InventoryReport-example-blood-inventory-disposal.html).

#### Наименьший snapshot

Базовый ресурс требует `status`, `countType` и `reportedDateTime`, UZ Core требует список с `location`, этот профиль требует `itemStatus`, и каждый ресурс указывает свой профиль в `meta.profile`:

```json
{
  "resourceType": "InventoryReport",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/blood-inventoryreport"] },
  "status": "active",
  "countType": "snapshot",
  "reportedDateTime": "2026-11-29T18:00:00+05:00",
  "inventoryListing": [ {
    "location": { "reference": "Location/[id]" },
    "itemStatus": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inventoryitem-inventory-status-cs",
      "code": "available"
    } ] },
    "item": [ {
      "quantity": { "value": 42, "unit": "Bag", "system": "http://snomed.info/sct", "code": "732982009" },
      "item": { "concept": { "coding": [ { "system": "http://snomed.info/sct", "code": "431069006" } ] } }
    } ]
  } ]
}
```

#### Snapshot с группой крови, ролью отправителя и литрами

Добавьте группу крови и резус-фактор в `item.category`, роль отправителя в расширении на `reporter` и второй список для того же запаса в литрах:

```json
{
  "resourceType": "InventoryReport",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/blood-inventoryreport"] },
  "status": "active",
  "countType": "snapshot",
  "reportedDateTime": "2026-11-29T18:00:00+05:00",
  "reporter": { "extension": [ {
    "url": "http://hl7.org/fhir/StructureDefinition/alternate-reference",
    "valueReference": { "reference": "PractitionerRole/[id]" }
  } ] },
  "inventoryListing": [ {
    "location": { "reference": "Location/[id]" },
    "itemStatus": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inventoryitem-inventory-status-cs",
      "code": "available"
    } ] },
    "item": [ {
      "category": { "coding": [ { "system": "http://snomed.info/sct", "code": "278149003" } ] },
      "quantity": { "value": 42, "unit": "Bag", "system": "http://snomed.info/sct", "code": "732982009" },
      "item": { "concept": { "coding": [ { "system": "http://snomed.info/sct", "code": "431069006" } ] } }
    } ]
  }, {
    "location": { "reference": "Location/[id]" },
    "itemStatus": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inventoryitem-inventory-status-cs",
      "code": "available"
    } ] },
    "item": [ {
      "category": { "coding": [ { "system": "http://snomed.info/sct", "code": "278149003" } ] },
      "quantity": { "value": 11, "unit": "L", "system": "http://unitsofmeasure.org", "code": "L" },
      "item": { "concept": { "coding": [ { "system": "http://snomed.info/sct", "code": "431069006" } ] } }
    } ]
  } ]
}
```

#### Утилизация

Difference добавляет тип операции и её причину, устанавливает `itemStatus` в `discarded` и ссылается на утилизируемый InventoryItem вместо типа продукта:

```json
{
  "resourceType": "InventoryReport",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/blood-inventoryreport"] },
  "status": "active",
  "countType": "difference",
  "operationType": { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inventory-operation-type-cs",
    "code": "invop-0001-00002"
  } ] },
  "operationTypeReason": { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inventory-operation-reason-cs",
    "code": "invrs-0001-00012"
  } ] },
  "reportedDateTime": "2026-11-29T15:20:00+05:00",
  "inventoryListing": [ {
    "location": { "reference": "Location/[id]" },
    "itemStatus": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inventoryitem-inventory-status-cs",
      "code": "discarded"
    } ] },
    "item": [ {
      "category": { "coding": [ { "system": "http://snomed.info/sct", "code": "278149003" } ] },
      "quantity": { "value": 1, "unit": "Bag", "system": "http://snomed.info/sct", "code": "732982009" },
      "item": { "reference": { "reference": "InventoryItem/[id]" } }
    } ]
  } ]
}
```

См. [Быстрый старт](#quick-start).
