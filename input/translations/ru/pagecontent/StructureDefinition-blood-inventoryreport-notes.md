> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Быстрый старт {#quick-start}

Типичные API-взаимодействия для данного профиля. Запросы требуют JWT-токена доступа - см. [Безопасность и аутентификация](https://dhp.uz/fhir/core/ru/api-access.html#security). `[base]` - это [базовый URL FHIR-сервера](https://dhp.uz/fhir/core/ru/api-access.html#endpoints); `|` отделяет кодовую систему от значения и должен быть URL-кодирован как `%7C`.

**Чтение отчёта по серверному id**

```
GET [base]/InventoryReport/[id]
```

**Поиск**

```
GET [base]/InventoryReport?identifier=[system]|[value]
GET [base]/InventoryReport?item=http://snomed.info/sct|431069006&status=active
GET [base]/InventoryReport?item-reference=InventoryItem/[id]
```

**Создание отчёта**

```
POST [base]/InventoryReport
```

**Обновление отчёта**

```
PUT [base]/InventoryReport/[id]
If-Match: W/"2"
```

При обновлении передавайте полученную от сервера версию в `If-Match`.

InventoryReport пока не включён в [CapabilityStatement](https://dhp.uz/fhir/core/ru/CapabilityStatement-DHPCapabilityStatement.html); приведённые выше запросы используют стандартные параметры поиска FHIR R5.

### Связанные материалы

- [Служба крови](blood-service.html#stock)
- [Группа крови и резус-фактор](ValueSet-blood-group-rh-vs.html), [тип продукта](https://dhp.uz/fhir/core/ru/ValueSet-blood-product-type-snomed-vs.html), [единицы](https://dhp.uz/fhir/core/ru/ValueSet-inventory-unit-vs.html)
