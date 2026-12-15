> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Быстрый старт {#quick-start}

Типичные API-взаимодействия для данного профиля. Запросы требуют JWT-токена доступа - см. [Безопасность и аутентификация](https://dhp.uz/fhir/core/ru/api-access.html#security). `[base]` - это [базовый URL FHIR-сервера](https://dhp.uz/fhir/core/ru/api-access.html#endpoints); `|` отделяет кодовую систему от значения и должен быть URL-кодирован как `%7C`.

**Чтение введения по серверному id и его предыдущих версий**

```http
GET [base]/MedicationAdministration/[id]
GET [base]/MedicationAdministration/[id]/_history
```

**Поиск**

```http
GET [base]/MedicationAdministration?identifier=https://dhp.uz/fhir/core/sid/doc/uz/dmed-administration%7C[value]
GET [base]/MedicationAdministration?identifier=https://dhp.uz/fhir/core/sid/doc/uz/dmed-treatment-course%7C[value]
GET [base]/MedicationAdministration?patient=Patient/[id]&date=ge2026-09-01
GET [base]/MedicationAdministration?patient=Patient/[id]&status=not-done
GET [base]/MedicationAdministration?encounter=Encounter/[id]
GET [base]/MedicationAdministration?performer=PractitionerRole/[id]
```

`identifier` совпадает с любым из трёх идентификаторов, поэтому идентификатор курса лечения возвращает все введения курса.

**Запись введения**

```http
POST [base]/MedicationAdministration
Content-Type: application/fhir+json
If-None-Exist: identifier=https://dhp.uz/fhir/core/sid/doc/uz/dmed-administration%7CADM-30814-01
```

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

`If-None-Exist` делает создание условным по бизнес-идентификатору: если ресурс с таким идентификатором уже существует, сервер не создаёт второй, поэтому повторная доставка безопасна.

**Пометка ошибочно записанного введения**

```http
PUT [base]/MedicationAdministration/[id]
Content-Type: application/fhir+json
If-Match: W/"1"
```

```json
{
  "resourceType": "MedicationAdministration",
  "id": "[id]",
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
  "status": "entered-in-error",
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

`If-Match` содержит ETag из последнего чтения; если ресурс с тех пор изменился, сервер отвечает `412 Precondition Failed`.

Полный список поддерживаемых параметров поиска приведён в [CapabilityStatement](https://dhp.uz/fhir/core/ru/CapabilityStatement-DHPCapabilityStatement.html).

### Связанные разделы

- [UZ Core MedicationAdministration](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-medicationadministration.html) &middot; [Prescription MedicationRequest](StructureDefinition-prescription-medicationrequest.html) &middot; [Prescription Medication](StructureDefinition-prescription-medication.html) &middot; [Prescription Provenance](StructureDefinition-prescription-provenance.html) &middot; [Prescription MedicationDispense](StructureDefinition-prescription-medicationdispense.html)
- [Введение лекарства](prescription.html#administering-the-medicine) &middot; [Отправка данных](prescription.html#sending-the-data)
- [Must Support](https://dhp.uz/fhir/core/ru/must-support.html) &middot; [Общие рекомендации](https://dhp.uz/fhir/core/ru/general-guidance.html)
