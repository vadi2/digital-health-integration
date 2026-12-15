> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

Prescription MedicationRequest - это одно назначенное лекарство в электронном амбулаторном рецепте: обычном или реимбурсируемом, покрываемом программой Государственного фонда медицинского страхования. Он основан на [UZ Core MedicationRequest](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-medicationrequest.html) и отправляется после того, как врач подписал рецепт, поэтому `draft` не используется. Рецепт указывает пациента ([Patient](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-patient.html)), выписавшего врача ([PractitionerRole](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-practitioner-role.html)) и назначаемое лекарство ([Prescription Medication](StructureDefinition-prescription-medication.html)); реимбурсируемый рецепт также указывает диагноз в `reason`. Подпись врача - это отдельный [Prescription Provenance](StructureDefinition-prescription-provenance.html), а каждая выдача в аптеке - это [Prescription MedicationDispense](StructureDefinition-prescription-medicationdispense.html), который ссылается на рецепт. Как данные рецепта отображаются на этот профиль, показано в разделе [Выписка рецепта](prescription.html#writing-a-prescription), а статус для каждого состояния процесса - в разделе [Статусы рецепта](prescription.html#prescription-statuses).

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](https://dhp.uz/fhir/core/ru/must-support.html)) - не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый Prescription MedicationRequest должен содержать

Каждый рецепт должен содержать:

- `meta.source` со значением `https://dhp.uz/fhir/source/dmed`, за которым может следовать фрагмент `#`;
- номер рецепта в `identifier` с `use` `official`, `type` `PLAC` и фиксированной `system` номеров рецептов;
- `status`, намерение `order` и категорию `outpatient`;
- `medication`, пациента (`subject`), время выписки рецепта (`authoredOn`) и выписавшего врача (`requester`);
- даты курса (`effectiveDosePeriod` с `start` и `end`);
- хотя бы одну `dosageInstruction` с `timing.repeat.frequency`, `period` и `periodUnit`, дозой с `value`, `unit`, `system` и `code` и либо путём введения (`route`), либо, когда назначенный путь обозначает способ, а не путь введения, способом (`method`);
- `dispenseRequest` с количеством к отпуску, ожидаемой длительностью обеспечения в днях UCUM (`d`, не более 90) и сроком действия рецепта (`validityPeriod` с `start` и `end`).

Реимбурсируемый рецепт также содержит категорию реимбурсируемого назначения `rembr-0001-00001` и должен содержать `reason`.

#### Каждый Prescription MedicationRequest должен поддерживать

- номер рецепта и UUID рецепта (`identifier`);
- статус, причину и время его изменения (`status`, `statusReason`, `statusChanged`);
- амбулаторную и реимбурсационную категории (`category`);
- лекарство (`medication`), пациента (`subject`) и приём, на котором выписан рецепт (`encounter`);
- когда и кем выписан рецепт (`authoredOn`, `requester`) и доверенное лицо, которое может получить лекарство (расширение trustee UZ Core);
- клиническую причину или диагноз (`reason`) и, для реимбурсируемого рецепта, решение о финансировании (`insurance`);
- даты курса (`effectiveDosePeriod`) и дозировку: указания для пациента (`patientInstruction`), кратность, длительность курса (`boundsDuration`), путь или способ введения и дозу;
- количество к отпуску, ожидаемую длительность обеспечения и срок действия рецепта (`dispenseRequest`).

### Сборка JSON, шаг за шагом

Примеры ниже идут от наименьшего валидного рецепта к полному обычному рецепту, а затем показывают, что добавляет реимбурсируемый рецепт. Полные эталонные экземпляры - рецепты [обычный](MedicationRequest-example-ordinary-prescription.html), [реимбурсируемый](MedicationRequest-example-reimbursement-prescription.html), [возвращённый на доработку](MedicationRequest-example-prescription-on-hold.html), [отменённый](MedicationRequest-example-prescription-cancelled.html) и [продлённый](MedicationRequest-example-prescription-renewed.html).

#### Наименьший Prescription MedicationRequest

Профиль требует номер рецепта, амбулаторную категорию, даты курса, одну инструкцию по дозировке и запрос на отпуск, а каждый ресурс указывает свой профиль в `meta.profile`. Этого достаточно для прохождения валидации:

```json
{
  "resourceType": "MedicationRequest",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-medicationrequest"
    ],
    "source": "https://dhp.uz/fhir/source/dmed"
  },
  "identifier": [
    {
      "use": "official",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "PLAC"
          }
        ]
      },
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-prescription",
      "value": "A00012076"
    }
  ],
  "status": "active",
  "intent": "order",
  "category": [
    {
      "coding": [
        {
          "system": "http://terminology.hl7.org/CodeSystem/medicationrequest-admin-location",
          "code": "outpatient"
        }
      ]
    }
  ],
  "medication": {
    "reference": {
      "reference": "Medication/example-prescription-medication"
    }
  },
  "subject": {
    "reference": "Patient/example-prescription-patient"
  },
  "authoredOn": "2026-09-17T09:00:00+05:00",
  "requester": {
    "reference": "PractitionerRole/example-prescriber-role"
  },
  "effectiveDosePeriod": {
    "start": "2026-09-17",
    "end": "2026-10-16"
  },
  "dosageInstruction": [
    {
      "timing": {
        "repeat": {
          "frequency": 3,
          "period": 1,
          "periodUnit": "d"
        }
      },
      "route": {
        "coding": [
          {
            "system": "http://snomed.info/sct",
            "code": "26643006"
          }
        ]
      },
      "doseAndRate": [
        {
          "doseQuantity": {
            "value": 1,
            "unit": "piece",
            "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-total-volume-local-units-cs",
            "code": "piece"
          }
        }
      ]
    }
  ],
  "dispenseRequest": {
    "validityPeriod": {
      "start": "2026-09-17",
      "end": "2026-12-15"
    },
    "quantity": {
      "value": 90,
      "unit": "piece",
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-total-volume-local-units-cs",
      "code": "piece"
    },
    "expectedSupplyDuration": {
      "value": 30,
      "unit": "day",
      "system": "http://unitsofmeasure.org",
      "code": "d"
    }
  }
}
```

`medication` имеет тип `CodeableReference`, поэтому ссылка на Medication находится внутри `reference`. Доза и количества используют единицу UZ Core `piece`; длительность обеспечения указывается в днях UCUM и не может превышать 90. Номер рецепта имеет фиксированный тип `PLAC`, потому что его присваивает система врача.

#### Обычный рецепт

Семейный врач назначает парацетамол по одной таблетке три раза в день в течение 30 дней при гонартрозе:

```json
{
  "resourceType": "MedicationRequest",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-medicationrequest"
    ],
    "source": "https://dhp.uz/fhir/source/dmed"
  },
  "identifier": [
    {
      "use": "official",
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code": "PLAC"
          }
        ]
      },
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-prescription",
      "value": "A00012076"
    },
    {
      "use": "secondary",
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-prescription-uuid",
      "value": "8fe0325e-79bb-4f0c-9e8a-3f47523578d1"
    }
  ],
  "status": "active",
  "intent": "order",
  "category": [
    {
      "coding": [
        {
          "system": "http://terminology.hl7.org/CodeSystem/medicationrequest-admin-location",
          "code": "outpatient",
          "display": "Outpatient"
        }
      ]
    }
  ],
  "medication": {
    "reference": {
      "reference": "Medication/example-prescription-medication"
    }
  },
  "subject": {
    "reference": "Patient/example-prescription-patient",
    "display": "Example patient"
  },
  "authoredOn": "2026-09-17T09:00:00+05:00",
  "requester": {
    "reference": "PractitionerRole/example-prescriber-role",
    "display": "Family doctor"
  },
  "reason": [
    {
      "concept": {
        "coding": [
          {
            "system": "http://hl7.org/fhir/sid/icd-10",
            "code": "M17.9",
            "display": "Gonarthrosis, unspecified"
          }
        ]
      },
      "reference": {
        "reference": "Condition/example-prescription-condition",
        "display": "Clinical indication"
      }
    }
  ],
  "effectiveDosePeriod": {
    "start": "2026-09-17",
    "end": "2026-10-16"
  },
  "dosageInstruction": [
    {
      "patientInstruction": "Take one tablet three times a day for 30 days.",
      "timing": {
        "repeat": {
          "boundsDuration": {
            "value": 30,
            "unit": "day",
            "system": "http://unitsofmeasure.org",
            "code": "d"
          },
          "frequency": 3,
          "period": 1,
          "periodUnit": "d"
        }
      },
      "route": {
        "coding": [
          {
            "system": "http://snomed.info/sct",
            "code": "26643006",
            "display": "Oral route"
          }
        ]
      },
      "doseAndRate": [
        {
          "doseQuantity": {
            "value": 1,
            "unit": "piece",
            "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-total-volume-local-units-cs",
            "code": "piece"
          }
        }
      ]
    }
  ],
  "dispenseRequest": {
    "validityPeriod": {
      "start": "2026-09-17",
      "end": "2026-12-15"
    },
    "quantity": {
      "value": 90,
      "unit": "piece",
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-total-volume-local-units-cs",
      "code": "piece"
    },
    "expectedSupplyDuration": {
      "value": 30,
      "unit": "day",
      "system": "http://unitsofmeasure.org",
      "code": "d"
    }
  }
}
```

`reason` указывает диагноз МКБ-10 и состояние пациента ([Condition](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-condition.html)). Длительность курса (`boundsDuration`) и даты курса (`effectiveDosePeriod`) хранятся отдельно от срока действия рецепта (`dispenseRequest.validityPeriod`), который длиннее, чтобы пациент успел получить лекарство. UUID рецепта - это второй идентификатор с `use` `secondary`.

#### Реимбурсируемый рецепт

[Реимбурсируемый рецепт](MedicationRequest-example-reimbursement-prescription.html) строится так же. Он добавляет в `category` код реимбурсируемого назначения и должен указывать в `reason` диагноз, дающий пациенту право на реимбурсацию; отличаются только эти элементы:

```json
{
  "category": [
    {
      "coding": [
        {
          "system": "http://terminology.hl7.org/CodeSystem/medicationrequest-admin-location",
          "code": "outpatient",
          "display": "Outpatient"
        }
      ]
    },
    {
      "coding": [
        {
          "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-request-order-type-cs",
          "code": "rembr-0001-00001",
          "display": "Reimburseable Order"
        }
      ]
    }
  ],
  "reason": [
    {
      "reference": {
        "reference": "Condition/example-reimbursement-condition",
        "display": "Diagnosis covered by the reimbursement programme"
      }
    }
  ]
}
```

Когда проверяющий возвращает рецепт врачу, его статус становится `on-hold`, а причина указывается в `statusReason.text`; отменённый рецепт имеет статус `cancelled`, кодированную причину в `statusReason` и время изменения в `statusChanged`. Решение о финансировании от интеграции Reimbursement добавляется в `insurance` позже и не меняет статус.

Примеры вызовов API приведены в разделе [Быстрый старт](#quick-start) внизу этой страницы.
