> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

Prescription MedicationDispense - это одна выдача лекарства аптекой по электронному рецепту или отказ аптеки в отпуске. Он основан на [UZ Core MedicationDispense](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-medication-dispense.html). Он ссылается на [Prescription MedicationRequest](StructureDefinition-prescription-medicationrequest.html) в `authorizingPrescription` и на [Prescription Medication](StructureDefinition-prescription-medication.html) выданной партии. Обычный рецепт может отпускаться частями, поэтому у него может быть несколько отпусков; реимбурсируемый рецепт отпускается полностью. Сумма продажи каждого отпуска - это отдельный [UZ Core ChargeItem](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-chargeitem.html) с тем же идентификатором. Как данные отпуска отображаются на этот профиль, показано в разделе [Отпуск лекарства](prescription.html#dispensing-the-medicine).

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](https://dhp.uz/fhir/core/ru/must-support.html)) - не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый Prescription MedicationDispense должен содержать

Каждый отпуск должен содержать:

- `meta.source` со значением `https://dhp.uz/fhir/source/dmed`, за которым может следовать фрагмент `#`;
- идентификатор отпуска в `identifier` с `use` `official` и фиксированной `system` отпусков;
- `status`, `medication` и пациента (`subject`);
- фармацевта (`performer.actor`), рецепт (`authorizingPrescription`) и время записи отпуска (`recorded`).

Отпуск со статусом `completed` также должен содержать количество (`value`, `unit`, `system` и `code`), время выдачи (`whenHandedOver`) и получателя (`receiver`). Отпуск со статусом `declined` должен содержать `notPerformedReason` и не содержать `whenHandedOver`. Код маркировки упаковки, если передаётся, содержит свою фиксированную `system` и `value` и не содержит `use`.

#### Каждый Prescription MedicationDispense должен поддерживать

- идентификатор отпуска и коды маркировки выданных упаковок (`identifier`);
- статус (`status`) и амбулаторную категорию (`category`);
- лекарство (`medication`), пациента (`subject`) и фармацевта (`performer`);
- рецепт (`authorizingPrescription`);
- выданное количество (`quantity`), время записи и выдачи (`recorded`, `whenHandedOver`) и получателя (`receiver`).

### Сборка JSON, шаг за шагом

Примеры ниже идут от наименьшего валидного выполненного отпуска к полному, а затем к отказу в отпуске. Полные эталонные экземпляры - [выполненный отпуск](MedicationDispense-example-prescription-dispense.html) и [отказ в отпуске](MedicationDispense-example-prescription-dispense-declined.html).

#### Наименьший Prescription MedicationDispense

Выполненному отпуску, помимо идентификатора, лекарства, пациента, фармацевта и рецепта, нужны количество, время выдачи и получатель, а каждый ресурс указывает свой профиль в `meta.profile`. Этого достаточно для прохождения валидации:

```json
{
  "resourceType": "MedicationDispense",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-medicationdispense"
    ],
    "source": "https://dhp.uz/fhir/source/dmed"
  },
  "identifier": [
    {
      "use": "official",
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-dispense",
      "value": "DISP-A00012076-01"
    }
  ],
  "status": "completed",
  "medication": {
    "reference": {
      "reference": "Medication/example-prescription-medication-batch"
    }
  },
  "subject": {
    "reference": "Patient/example-prescription-patient"
  },
  "performer": [
    {
      "actor": {
        "reference": "PractitionerRole/example-pharmacist-role"
      }
    }
  ],
  "authorizingPrescription": [
    {
      "reference": "MedicationRequest/example-ordinary-prescription"
    }
  ],
  "quantity": {
    "value": 80,
    "unit": "piece",
    "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-total-volume-local-units-cs",
    "code": "piece"
  },
  "recorded": "2026-09-18T10:40:00+05:00",
  "whenHandedOver": "2026-09-18T10:40:00+05:00",
  "receiver": [
    {
      "reference": "Patient/example-prescription-patient"
    }
  ]
}
```

`authorizingPrescription` указывает ровно один рецепт. Количество использует единицу UZ Core `piece`, как и рецепт.

#### Выполненный отпуск

Фармацевт выдаёт 80 из 90 назначенных таблеток из одной партии; остальное можно отпустить позже:

```json
{
  "resourceType": "MedicationDispense",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-medicationdispense"
    ],
    "source": "https://dhp.uz/fhir/source/dmed"
  },
  "identifier": [
    {
      "use": "official",
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-dispense",
      "value": "DISP-A00012076-01"
    },
    {
      "system": "https://mobile-api.aslbelgisi.uz/marking",
      "value": "010950600013435221DEMO-PACK-001"
    },
    {
      "system": "https://mobile-api.aslbelgisi.uz/marking",
      "value": "010950600013435221DEMO-PACK-002"
    }
  ],
  "status": "completed",
  "category": [
    {
      "coding": [
        {
          "system": "http://hl7.org/fhir/medicationdispense-admin-location",
          "code": "outpatient",
          "display": "Outpatient"
        }
      ]
    }
  ],
  "medication": {
    "reference": {
      "reference": "Medication/example-prescription-medication-batch"
    }
  },
  "subject": {
    "reference": "Patient/example-prescription-patient",
    "display": "Example patient"
  },
  "performer": [
    {
      "actor": {
        "reference": "PractitionerRole/example-pharmacist-role",
        "display": "Example pharmacist"
      }
    }
  ],
  "authorizingPrescription": [
    {
      "reference": "MedicationRequest/example-ordinary-prescription"
    }
  ],
  "quantity": {
    "value": 80,
    "unit": "piece",
    "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-total-volume-local-units-cs",
    "code": "piece"
  },
  "recorded": "2026-09-18T10:40:00+05:00",
  "whenHandedOver": "2026-09-18T10:40:00+05:00",
  "receiver": [
    {
      "reference": "Patient/example-prescription-patient",
      "display": "Example patient"
    }
  ]
}
```

Каждый код маркировки обозначает одну выданную упаковку, а GTIN препарата указан в Medication партии. Отпуск идентифицирует только идентификатор отпуска: не используйте коды маркировки или партию для обновления или устранения дубликатов отпусков. Коды маркировки могут отсутствовать, поэтому отпуск без них не отклоняется, а количество из них не выводится. Ошибочно записанный отпуск переводится в `entered-in-error` вместе с его ChargeItem.

#### Отказ в отпуске

Если аптека не может отпустить лекарство, она отправляет отпуск со статусом `declined`, причиной и без выдачи:

```json
{
  "resourceType": "MedicationDispense",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-medicationdispense"
    ],
    "source": "https://dhp.uz/fhir/source/dmed"
  },
  "identifier": [
    {
      "use": "official",
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-dispense",
      "value": "DISP-A00012076-02"
    }
  ],
  "status": "declined",
  "notPerformedReason": {
    "concept": {
      "coding": [
        {
          "system": "http://hl7.org/fhir/CodeSystem/medicationdispense-status-reason",
          "code": "frr04",
          "display": "Product unavailable"
        }
      ]
    }
  },
  "medication": {
    "reference": {
      "reference": "Medication/example-prescription-medication"
    }
  },
  "subject": {
    "reference": "Patient/example-prescription-patient"
  },
  "performer": [
    {
      "actor": {
        "reference": "PractitionerRole/example-pharmacist-role"
      }
    }
  ],
  "authorizingPrescription": [
    {
      "reference": "MedicationRequest/example-ordinary-prescription"
    }
  ],
  "recorded": "2026-09-19T09:15:00+05:00"
}
```

Примеры вызовов API приведены в разделе [Быстрый старт](#quick-start) внизу этой страницы.
