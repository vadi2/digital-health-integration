> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Быстрый старт {#quick-start}

Типичные API-взаимодействия для данного профиля. Запросы требуют JWT-токена доступа - см. [Безопасность и аутентификация](https://dhp.uz/fhir/core/ru/api-access.html#security). `[base]` - это [базовый URL FHIR-сервера](https://dhp.uz/fhir/core/ru/api-access.html#endpoints); `|` отделяет кодовую систему от значения и должен быть URL-кодирован как `%7C`.

**Чтение подписи по серверному id**

```http
GET [base]/Provenance/[id]
```

**Поиск**

```http
GET [base]/Provenance?target=MedicationRequest/[id]
GET [base]/Provenance?patient=Patient/[id]&recorded=ge2026-09-01
GET [base]/Provenance?agent=PractitionerRole/[id]
GET [base]/MedicationRequest?identifier=https://dhp.uz/fhir/core/sid/doc/uz/dmed-prescription%7C[number]&_revinclude=Provenance:target
```

**Запись подписи**

```http
POST [base]/Provenance
Content-Type: application/fhir+json
```

```json
{
  "resourceType": "Provenance",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-provenance"
    ],
    "source": "https://dhp.uz/fhir/source/dmed"
  },
  "target": [
    {
      "reference": "MedicationRequest/example-ordinary-prescription"
    }
  ],
  "occurredDateTime": "2026-09-17T09:01:00+05:00",
  "recorded": "2026-09-17T09:01:05+05:00",
  "activity": {
    "coding": [
      {
        "system": "http://terminology.hl7.org/CodeSystem/v3-DocumentCompletion",
        "code": "LA",
        "display": "legally authenticated"
      }
    ]
  },
  "patient": {
    "reference": "Patient/example-prescription-patient",
    "display": "Example patient"
  },
  "agent": [
    {
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/provenance-participant-type",
            "code": "author",
            "display": "Author"
          }
        ]
      },
      "who": {
        "reference": "PractitionerRole/example-prescriber-role",
        "display": "Family doctor"
      }
    }
  ],
  "signature": [
    {
      "type": [
        {
          "system": "urn:iso-astm:E1762-95:2013",
          "code": "1.2.840.10065.1.12.1.1",
          "display": "Author's Signature"
        }
      ],
      "when": "2026-09-17T09:01:05+05:00",
      "who": {
        "reference": "PractitionerRole/example-prescriber-role",
        "display": "Family doctor"
      },
      "targetFormat": "application/fhir+json",
      "sigFormat": "application/jose",
      "data": "ZXhhbXBsZS1zaWduYXR1cmU="
    }
  ]
}
```

Отправляйте Provenance в том же транзакционном Bundle, что и подписываемую версию рецепта, указав в `target` `fullUrl` рецепта, как в [транзакции рецепта](Bundle-example-prescription-transaction.html). У Provenance нет бизнес-идентификатора, и он не обновляется: подписание отредактированного рецепта создаёт новый Provenance.

Параметры поиска соответствуют [FHIR R5 Provenance](https://hl7.org/fhir/R5/provenance.html#search).

### Связанные разделы

- [UZ Core Provenance](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-provenance.html) &middot; [Prescription MedicationRequest](StructureDefinition-prescription-medicationrequest.html) &middot; [Prescription Medication](StructureDefinition-prescription-medication.html) &middot; [Prescription MedicationDispense](StructureDefinition-prescription-medicationdispense.html) &middot; [Prescription MedicationAdministration](StructureDefinition-prescription-medicationadministration.html)
- [Подписание рецепта](prescription.html#signing-the-prescription) &middot; [Отправка данных](prescription.html#sending-the-data)
- [Must Support](https://dhp.uz/fhir/core/ru/must-support.html) &middot; [Общие рекомендации](https://dhp.uz/fhir/core/ru/general-guidance.html)
