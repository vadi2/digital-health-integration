### Quick Start {#quick-start}

Common API interactions for this profile. Requests require a JWT access token - see [Security and authentication](https://dhp.uz/fhir/core/en/api-access.html#security). `[base]` is the [FHIR server base URL](https://dhp.uz/fhir/core/en/api-access.html#endpoints); `|` separates a code system from its value and must be URL-encoded as `%7C`.

**Read a prescription by server id, and its earlier versions**

```http
GET [base]/MedicationRequest/[id]
GET [base]/MedicationRequest/[id]/_history
```

**Search**

```http
GET [base]/MedicationRequest?identifier=https://dhp.uz/fhir/core/sid/doc/uz/dmed-prescription%7C[number]
GET [base]/MedicationRequest?identifier=https://dhp.uz/fhir/core/sid/doc/uz/dmed-prescription-uuid%7C[uuid]
GET [base]/MedicationRequest?patient=Patient/[id]&status=active
GET [base]/MedicationRequest?patient=Patient/[id]&category=https://terminology.dhp.uz/fhir/core/CodeSystem/medication-request-order-type-cs%7Crembr-0001-00001
GET [base]/MedicationRequest?requester=PractitionerRole/[id]&authoredon=ge2026-09-01
GET [base]/MedicationRequest?encounter=Encounter/[id]
```

**Fetch a prescription with its medicine and dispenses**

```http
GET [base]/MedicationRequest?identifier=https://dhp.uz/fhir/core/sid/doc/uz/dmed-prescription%7C[number]&_include=MedicationRequest:medication&_revinclude=MedicationDispense:prescription
```

**Create a prescription**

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

`If-None-Exist` makes the create conditional on the business identifier: when a resource with that identifier already exists, the server does not create a second one, so a repeated delivery is safe. In a transaction Bundle the same query goes in `entry.request.ifNoneExist`, as in the [prescription transaction](Bundle-example-prescription-transaction.html).

**Cancel a prescription**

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

A status change is a version-aware update of the whole resource: here the prescription is cancelled with a coded reason and the time of the change. `If-Match` carries the ETag from your last read; the server answers `412 Precondition Failed` if the resource changed since.

See the [CapabilityStatement](https://dhp.uz/fhir/core/en/CapabilityStatement-DHPCapabilityStatement.html) for the full list of supported search parameters.

### Related

- [UZ Core MedicationRequest](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-medicationrequest.html) &middot; [Prescription Medication](StructureDefinition-prescription-medication.html) &middot; [Prescription Provenance](StructureDefinition-prescription-provenance.html) &middot; [Prescription MedicationDispense](StructureDefinition-prescription-medicationdispense.html) &middot; [Prescription MedicationAdministration](StructureDefinition-prescription-medicationadministration.html)
- [Writing a prescription](prescription.html#writing-a-prescription) &middot; [Sending the data](prescription.html#sending-the-data)
- [Must Support](https://dhp.uz/fhir/core/en/must-support.html) &middot; [General guidance](https://dhp.uz/fhir/core/en/general-guidance.html)
