> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Быстрый старт {#quick-start}

Типичные API-взаимодействия для данного профиля. Запросы требуют JWT-токена доступа - см. [Безопасность и аутентификация](https://dhp.uz/fhir/core/ru/api-access.html#security). `[base]` - это [базовый URL FHIR-сервера](https://dhp.uz/fhir/core/ru/api-access.html#endpoints); `|` отделяет кодовую систему от значения и должен быть URL-кодирован как `%7C`.

**Чтение отпуска по серверному id и его предыдущих версий**

```http
GET [base]/MedicationDispense/[id]
GET [base]/MedicationDispense/[id]/_history
```

**Поиск**

```http
GET [base]/MedicationDispense?identifier=https://dhp.uz/fhir/core/sid/doc/uz/dmed-dispense%7C[value]
GET [base]/MedicationDispense?prescription=MedicationRequest/[id]
GET [base]/MedicationDispense?patient=Patient/[id]&status=completed
GET [base]/MedicationDispense?performer=PractitionerRole/[id]&whenhandedover=ge2026-09-01
GET [base]/MedicationDispense?identifier=https://mobile-api.aslbelgisi.uz/marking%7C[code]
# Все отпуски препарата: сначала Medication его партий по GTIN...
GET [base]/Medication?identifier=https://mobile-api.aslbelgisi.uz/gtin%7C[gtin]&_elements=id
# ...затем отпуски любой из этих партий
GET [base]/MedicationDispense?medication=Medication/[id1],Medication/[id2]
```

У одного GTIN может быть несколько Medication, по одному на партию, поэтому перечислите все id, которые вернул первый поиск. Поиск по GTIN и коду маркировки позволяет проследить препарат или упаковку до отпусков; он не идентифицирует отпуск.

**Создание отпуска**

```http
POST [base]/MedicationDispense
Content-Type: application/fhir+json
If-None-Exist: identifier=https://dhp.uz/fhir/core/sid/doc/uz/dmed-dispense%7CDISP-A00012076-01
```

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

`If-None-Exist` делает создание условным по бизнес-идентификатору: если ресурс с таким идентификатором уже существует, сервер не создаёт второй, поэтому повторная доставка безопасна. В транзакционном Bundle тот же запрос указывается в `entry.request.ifNoneExist`, как в [транзакции отпуска](Bundle-example-prescription-dispense-transaction.html). Делайте создание условным только по идентификатору отпуска, никогда по коду маркировки: коды маркировки могут отсутствовать, а у ошибочного отпуска и его замены код может совпадать.

**Пометка ошибочно записанного отпуска**

```http
PUT [base]/MedicationDispense/[id]
Content-Type: application/fhir+json
If-Match: W/"1"
```

```json
{
  "resourceType": "MedicationDispense",
  "id": "[id]",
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
  "status": "entered-in-error",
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

`If-Match` содержит ETag из последнего чтения; если ресурс с тех пор изменился, сервер отвечает `412 Precondition Failed`. ChargeItem с тем же идентификатором также переводится в `entered-in-error`.

Полный список поддерживаемых параметров поиска приведён в [CapabilityStatement](https://dhp.uz/fhir/core/ru/CapabilityStatement-DHPCapabilityStatement.html).

### Связанные разделы

- [UZ Core MedicationDispense](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-medication-dispense.html) &middot; [Prescription MedicationRequest](StructureDefinition-prescription-medicationrequest.html) &middot; [Prescription Medication](StructureDefinition-prescription-medication.html) &middot; [Prescription Provenance](StructureDefinition-prescription-provenance.html) &middot; [Prescription MedicationAdministration](StructureDefinition-prescription-medicationadministration.html)
- [Отпуск лекарства](prescription.html#dispensing-the-medicine) &middot; [Отправка данных](prescription.html#sending-the-data)
- [Must Support](https://dhp.uz/fhir/core/ru/must-support.html) &middot; [Общие рекомендации](https://dhp.uz/fhir/core/ru/general-guidance.html)
