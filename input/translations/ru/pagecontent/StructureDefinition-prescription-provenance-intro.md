> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

Prescription Provenance фиксирует подпись врача под одной версией рецепта. Он основан на базовом Provenance, а не на [UZ Core Provenance](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-provenance.html), потому что UZ Core Provenance пока не допускает MedicationRequest в `target`, и сохраняет связку видов деятельности UZ Core. Он отправляется вместе с [Prescription MedicationRequest](StructureDefinition-prescription-medicationrequest.html) при подписании рецепта и снова, в виде нового Provenance, когда рецепт подписывается после редактирования; изменения статуса и согласования здесь не фиксируются. Как данные подписи отображаются на этот профиль, показано в разделе [Подписание рецепта](prescription.html#signing-the-prescription).

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](https://dhp.uz/fhir/core/ru/must-support.html)) - не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый Prescription Provenance должен содержать

Каждый Provenance должен содержать:

- `meta.source` со значением `https://dhp.uz/fhir/source/dmed`, за которым может следовать фрагмент `#`;
- подписанный ресурс в `target`;
- время подписания (`occurredDateTime`) и время записи (`recorded`);
- вид деятельности (`activity`) из [видов деятельности provenance UZ Core](https://dhp.uz/fhir/core/ru/ValueSet-provenance-activity-types-vs.html);
- пациента (`patient`);
- хотя бы одного участника (`agent`) с `type` и [PractitionerRole](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-practitioner-role.html) в `who`.

Если передаётся `signature`, она должна содержать `type`, `when`, `who`, `targetFormat`, `sigFormat` и `data`.

#### Каждый Prescription Provenance должен поддерживать

- подписанный рецепт (`target`);
- время подписания и записи (`occurredDateTime`, `recorded`);
- вид деятельности (`activity`) и пациента (`patient`);
- подписавшего и его роль (`agent.type`, `agent.who`);
- цифровую подпись (`signature`) с её типом, временем, подписавшим, форматами и данными.

### Сборка JSON, шаг за шагом

Примеры ниже идут от наименьшего валидного Provenance к полной подписи. Полный эталонный экземпляр - [подпись рецепта](Provenance-example-prescription-signature.html).

#### Наименьший Prescription Provenance

Профиль требует подписанный ресурс, время, вид деятельности, пациента и автора, а каждый ресурс указывает свой профиль в `meta.profile`. Этого достаточно для прохождения валидации:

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
        "code": "LA"
      }
    ]
  },
  "patient": {
    "reference": "Patient/example-prescription-patient"
  },
  "agent": [
    {
      "type": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/provenance-participant-type",
            "code": "author"
          }
        ]
      },
      "who": {
        "reference": "PractitionerRole/example-prescriber-role"
      }
    }
  ]
}
```

`LA` (юридически заверено) - вид деятельности для подписанного рецепта, а тип участника `author` обозначает выписавшего врача.

#### Подписанный рецепт

Врач подписывает рецепт через минуту после выписки:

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

Подпись охватывает FHIR JSON рецепта (`targetFormat`) и является JSON Web Signature (`sigFormat` `application/jose`); `data` содержит её в Base64. Подпись относится к одной версии рецепта: когда врач редактирует и снова подписывает его, отправьте новый Provenance.

Примеры вызовов API приведены в разделе [Быстрый старт](#quick-start) внизу этой страницы.
