> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

Prescription MedicationAdministration фиксирует дозу, которую медсестра или другой сотрудник ввёл пациенту в ходе курса лечения в поликлинике или стационаре. Он основан на [UZ Core MedicationAdministration](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-medicationadministration.html). Введения не зависят от электронных рецептов, поэтому `request` не используется, а самостоятельный приём лекарств дома не фиксируется. Каждое введение содержит идентификаторы курса лечения и назначения курса, а также ссылается на план курса ([CarePlan](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-careplan.html)) в `basedOn` и на приём ([Encounter](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-encounter.html)), если они есть в DHP. Лекарство - это [Prescription Medication](StructureDefinition-prescription-medication.html) единицы запаса отделения, из которой оно взято. Как данные введения отображаются на этот профиль, показано в разделе [Введение лекарства](prescription.html#administering-the-medicine).

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](https://dhp.uz/fhir/core/ru/must-support.html)) - не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый Prescription MedicationAdministration должен содержать

Каждое введение должно содержать:

- `meta.source` со значением `https://dhp.uz/fhir/source/dmed`, за которым может следовать фрагмент `#`;
- три идентификатора, каждый со своей фиксированной `system` и `value`: введения (с `use` `official`), курса лечения и назначения курса;
- `status`, `medication` и пациента ([Patient](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-patient.html), `subject`);
- время введения дозы (`occurenceDateTime`) и время записи (`recorded`);
- кто ввёл дозу (`performer.actor`, [PractitionerRole](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-practitioner-role.html));
- `dosage` с дозой (`value`, `unit`, `system` и `code`) и путём введения (`route`) или, для двух способов введения без пути, способом (`method`).

#### Каждый Prescription MedicationAdministration должен поддерживать

- идентификаторы введения, курса лечения и назначения курса (`identifier`);
- статус и, для невведённой дозы, причину (`status`, `statusReason`);
- лекарство (`medication`), пациента (`subject`), курс лечения (`basedOn`) и приём (`encounter`);
- время введения и записи (`occurenceDateTime`, `recorded`) и кто ввёл дозу (`performer`);
- дозировку: текст, путь, способ введения и дозу (`dosage`).

### Сборка JSON, шаг за шагом

Примеры ниже идут от наименьшего валидного введения к полному. Полные эталонные экземпляры - [введённая доза](MedicationAdministration-example-prescription-administration.html) и [невведённая доза](MedicationAdministration-example-prescription-administration-not-done.html).

#### Наименьший Prescription MedicationAdministration

Профиль требует три идентификатора, лекарство, пациента, время, исполнителя, дозу и путь или способ введения, а каждый ресурс указывает свой профиль в `meta.profile`. Этого достаточно для прохождения валидации:

```json
{
  "resourceType": "MedicationAdministration",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-medicationadministration"
    ],
    "source": "https://dhp.uz/fhir/source/dmed"
  },
  "identifier": [
    {
      "use": "official",
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-administration",
      "value": "ADM-30814-01"
    },
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-treatment-course",
      "value": "30814"
    },
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-treatment-course-order",
      "value": "30814-1"
    }
  ],
  "status": "completed",
  "medication": {
    "reference": {
      "reference": "Medication/example-prescription-course-medication"
    }
  },
  "subject": {
    "reference": "Patient/example-prescription-patient"
  },
  "occurenceDateTime": "2026-09-18T08:00:00+05:00",
  "recorded": "2026-09-18T08:01:00+05:00",
  "performer": [
    {
      "actor": {
        "reference": {
          "reference": "PractitionerRole/example-nurse-role"
        }
      }
    }
  ],
  "dosage": {
    "route": {
      "coding": [
        {
          "system": "http://snomed.info/sct",
          "code": "26643006"
        }
      ]
    },
    "dose": {
      "value": 1,
      "unit": "piece",
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-total-volume-local-units-cs",
      "code": "piece"
    }
  }
}
```

`occurenceDateTime` - это написание элемента в R5. `performer.actor` имеет тип `CodeableReference`, поэтому PractitionerRole находится внутри `reference`.

#### Доза в курсе лечения

Медсестра даёт пациенту одну таблетку парацетамола внутрь в первый день курса лечения, начатого на амбулаторном приёме:

```json
{
  "resourceType": "MedicationAdministration",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-medicationadministration"
    ],
    "source": "https://dhp.uz/fhir/source/dmed"
  },
  "identifier": [
    {
      "use": "official",
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-administration",
      "value": "ADM-30814-01"
    },
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-treatment-course",
      "value": "30814"
    },
    {
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-treatment-course-order",
      "value": "30814-1"
    }
  ],
  "basedOn": [
    {
      "reference": "CarePlan/example-prescription-treatment-course",
      "display": "Treatment course"
    }
  ],
  "status": "completed",
  "medication": {
    "concept": {
      "coding": [
        {
          "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inn-medication-name-cs",
          "code": "005325",
          "display": "paracetamol"
        }
      ]
    },
    "reference": {
      "reference": "Medication/example-prescription-course-medication"
    }
  },
  "subject": {
    "reference": "Patient/example-prescription-patient",
    "display": "Example patient"
  },
  "encounter": {
    "reference": "Encounter/example-prescription-appointment"
  },
  "occurenceDateTime": "2026-09-18T08:00:00+05:00",
  "recorded": "2026-09-18T08:01:00+05:00",
  "performer": [
    {
      "actor": {
        "reference": {
          "reference": "PractitionerRole/example-nurse-role",
          "display": "Example nurse"
        }
      }
    }
  ],
  "dosage": {
    "text": "One tablet administered orally",
    "route": {
      "coding": [
        {
          "system": "http://snomed.info/sct",
          "code": "26643006",
          "display": "Oral route"
        }
      ]
    },
    "dose": {
      "value": 1,
      "unit": "piece",
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-total-volume-local-units-cs",
      "code": "piece"
    }
  }
}
```

`medication` содержит и код МНН, и Medication запаса отделения. `basedOn` и `encounter` заполнены, потому что курс начат на амбулаторном приёме и в DHP есть его CarePlan и Encounter; для остальных курсов введения связывают только идентификаторы. Когда способ введения обозначает способ, а не путь, его код передаётся в `dosage.method` вместе с путём. Невведённая доза имеет статус `not-done` и причину в `statusReason`, как в примере [невведённой дозы](MedicationAdministration-example-prescription-administration-not-done.html).

Примеры вызовов API приведены в разделе [Быстрый старт](#quick-start) внизу этой страницы.
