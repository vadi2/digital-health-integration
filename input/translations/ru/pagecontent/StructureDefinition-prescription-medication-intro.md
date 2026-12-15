> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

Prescription Medication - это лекарство интеграции Prescription: препарат из реестра, назначаемый в рецепте, партия, выданная аптекой, или единица запаса отделения, из которой медсестра вводит лекарство. Он основан на [UZ Core Medication](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-medication.html). `code` - это код МНН UZ Core или код WHO ATC, если для лекарства нет МНН в UZ Core, а лекарственная форма - это код лекарственной формы UZ Core. [Prescription MedicationRequest](StructureDefinition-prescription-medicationrequest.html) ссылается на препарат из реестра, [Prescription MedicationDispense](StructureDefinition-prescription-medicationdispense.html) - на отдельный Medication выданной партии, общий для всех отпусков этой партии, а [Prescription MedicationAdministration](StructureDefinition-prescription-medicationadministration.html) - на единицу запаса отделения. Как данные о лекарстве отображаются на этот профиль, показано в разделе [Выбор лекарства](prescription.html#choosing-the-medicine).

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](https://dhp.uz/fhir/core/ru/must-support.html)) - не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый Prescription Medication должен содержать

Каждое лекарство должно содержать `code`, `status` и лекарственную форму (`doseForm`). Если передаётся идентификатор лекарства исходной системы, он содержит `use` `official`, фиксированную `system` и `value`.

#### Каждый Prescription Medication должен поддерживать

- идентификатор лекарства исходной системы и идентификатор реестра Фармацевтического комитета (`identifier`);
- код МНН или АТХ лекарства (`code`);
- статус (`status`) и лекарственную форму (`doseForm`).

Элементы Must Support, унаследованные от UZ Core Medication, например компоненты комбинированного препарата и партия, также применяются.

### Сборка JSON, шаг за шагом

Примеры ниже идут от наименьшего валидного лекарства к препарату из реестра и выданной партии. Полные эталонные экземпляры - [препарат из реестра](Medication-example-prescription-medication.html), [реимбурсируемый препарат](Medication-example-prescription-reimbursement-medication.html), [выданная партия](Medication-example-prescription-medication-batch.html) и [единица запаса отделения](Medication-example-prescription-course-medication.html).

#### Наименьший Prescription Medication

Профиль требует `code`, `status` и `doseForm`, а каждый ресурс указывает свой профиль в `meta.profile`. Этого достаточно для прохождения валидации:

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

Код - это код МНН UZ Core для парацетамола, а `TAB101` - лекарственная форма UZ Core для таблеток.

#### Препарат из реестра

Лекарство, которое врач выбирает для рецепта, - это препарат из реестра Фармацевтического комитета:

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

Первый идентификатор - номер лекарства в исходной системе, второй - идентификатор группы упаковок в реестре, определённый в UZ Core. `meta.source` указывает исходную систему, как и в других ресурсах рецепта. Наименования приведены на английском языке, поэтому в ресурсе `language` равен `en`. Комбинированный препарат получает код АТХ в `code`, а каждый компонент - свой МНН в `ingredient.item`.

#### Выданная партия

Партия, выданная аптекой, - это отдельный Medication с теми же данными препарата и партией:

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

Все отпуски одной партии ссылаются на один и тот же Medication: прежде чем создавать новый, найдите его по идентификатору реестра и номеру партии. [Единица запаса отделения](Medication-example-prescription-course-medication.html), используемая в курсе лечения, строится так же, но с идентификатором запаса отделения вместо идентификаторов реестра.

Примеры вызовов API приведены в разделе [Быстрый старт](#quick-start) внизу этой страницы.
