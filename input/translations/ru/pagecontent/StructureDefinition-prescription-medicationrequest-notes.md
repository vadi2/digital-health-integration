> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Быстрый старт {#quick-start}

Типичные API-взаимодействия для данного профиля. Запросы требуют JWT-токена доступа - см. [Безопасность и аутентификация](https://dhp.uz/fhir/core/ru/api-access.html#security). `[base]` - это [базовый URL FHIR-сервера](https://dhp.uz/fhir/core/ru/api-access.html#endpoints); `|` отделяет кодовую систему от значения и должен быть URL-кодирован как `%7C`.

**Чтение рецепта по серверному id и его предыдущих версий**

```http
GET [base]/MedicationRequest/[id]
GET [base]/MedicationRequest/[id]/_history
```

**Поиск**

```http
GET [base]/MedicationRequest?identifier=https://dhp.uz/fhir/core/sid/doc/uz/dmed-prescription%7C[number]
GET [base]/MedicationRequest?identifier=https://dhp.uz/fhir/core/sid/doc/uz/dmed-prescription-uuid%7C[uuid]
GET [base]/MedicationRequest?patient=Patient/[id]&status=active
GET [base]/MedicationRequest?patient=Patient/[id]&category=https://terminology.dhp.uz/fhir/core/CodeSystem/medication-request-order-type-cs%7Crembr-0001-00001
GET [base]/MedicationRequest?requester=PractitionerRole/[id]&authoredon=ge2026-09-01
GET [base]/MedicationRequest?encounter=Encounter/[id]
```

**Получение рецепта вместе с лекарством и отпусками**

```http
GET [base]/MedicationRequest?identifier=https://dhp.uz/fhir/core/sid/doc/uz/dmed-prescription%7C[number]&_include=MedicationRequest:medication&_revinclude=MedicationDispense:prescription
```

**Создание рецепта**

```http
POST [base]/MedicationRequest
Content-Type: application/fhir+json
If-None-Exist: identifier=https://dhp.uz/fhir/core/sid/doc/uz/dmed-prescription%7CA00012076
```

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

`If-None-Exist` делает создание условным по бизнес-идентификатору: если ресурс с таким идентификатором уже существует, сервер не создаёт второй, поэтому повторная доставка безопасна. В транзакционном Bundle тот же запрос указывается в `entry.request.ifNoneExist`, как в [транзакции рецепта](Bundle-example-prescription-transaction.html).

**Отмена рецепта**

```http
PUT [base]/MedicationRequest/[id]
Content-Type: application/fhir+json
If-Match: W/"3"
```

```json
{
  "resourceType": "MedicationRequest",
  "id": "[id]",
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
  "status": "cancelled",
  "statusReason": {
    "coding": [
      {
        "system": "http://snomed.info/sct",
        "code": "438833006",
        "display": "Administration of medication contraindicated"
      }
    ]
  },
  "statusChanged": "2026-09-18T09:10:00+05:00",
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

Изменение статуса - это обновление всего ресурса с учётом версии: здесь рецепт отменяется с кодированной причиной и временем изменения. `If-Match` содержит ETag из последнего чтения; если ресурс с тех пор изменился, сервер отвечает `412 Precondition Failed`.

Полный список поддерживаемых параметров поиска приведён в [CapabilityStatement](https://dhp.uz/fhir/core/ru/CapabilityStatement-DHPCapabilityStatement.html).

### Связанные разделы

- [UZ Core MedicationRequest](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-medicationrequest.html) &middot; [Prescription Medication](StructureDefinition-prescription-medication.html) &middot; [Prescription Provenance](StructureDefinition-prescription-provenance.html) &middot; [Prescription MedicationDispense](StructureDefinition-prescription-medicationdispense.html) &middot; [Prescription MedicationAdministration](StructureDefinition-prescription-medicationadministration.html)
- [Выписка рецепта](prescription.html#writing-a-prescription) &middot; [Отправка данных](prescription.html#sending-the-data)
- [Must Support](https://dhp.uz/fhir/core/ru/must-support.html) &middot; [Общие рекомендации](https://dhp.uz/fhir/core/ru/general-guidance.html)
