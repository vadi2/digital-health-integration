### Quick Start {#quick-start}

Common API interactions for this profile. Requests require a JWT access token - see [Security and authentication](https://dhp.uz/fhir/core/en/api-access.html#security). `[base]` is the [FHIR server base URL](https://dhp.uz/fhir/core/en/api-access.html#endpoints); `|` separates a code system from its value and must be URL-encoded as `%7C`.

**Read an administration by server id, and its earlier versions**

```http
GET [base]/MedicationAdministration/[id]
GET [base]/MedicationAdministration/[id]/_history
```

**Search**

```http
GET [base]/MedicationAdministration?identifier=https://dhp.uz/fhir/core/sid/doc/uz/dmed-administration%7C[value]
GET [base]/MedicationAdministration?identifier=https://dhp.uz/fhir/core/sid/doc/uz/dmed-treatment-course%7C[value]
GET [base]/MedicationAdministration?patient=Patient/[id]&date=ge2026-09-01
GET [base]/MedicationAdministration?patient=Patient/[id]&status=not-done
GET [base]/MedicationAdministration?encounter=Encounter/[id]
GET [base]/MedicationAdministration?performer=PractitionerRole/[id]
```

`identifier` matches any of the three identifiers, so the treatment course identifier returns every administration of the course.

**Record an administration**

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

`If-None-Exist` makes the create conditional on the business identifier: when a resource with that identifier already exists, the server does not create a second one, so a repeated delivery is safe.

**Mark an administration recorded by mistake**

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

`If-Match` carries the ETag from your last read; the server answers `412 Precondition Failed` if the resource changed since.

See the [CapabilityStatement](https://dhp.uz/fhir/core/en/CapabilityStatement-DHPCapabilityStatement.html) for the full list of supported search parameters.

### Related

- [UZ Core MedicationAdministration](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-medicationadministration.html) &middot; [Prescription MedicationRequest](StructureDefinition-prescription-medicationrequest.html) &middot; [Prescription Medication](StructureDefinition-prescription-medication.html) &middot; [Prescription Provenance](StructureDefinition-prescription-provenance.html) &middot; [Prescription MedicationDispense](StructureDefinition-prescription-medicationdispense.html)
- [Administering the medicine](prescription.html#administering-the-medicine) &middot; [Sending the data](prescription.html#sending-the-data)
- [Must Support](https://dhp.uz/fhir/core/en/must-support.html) &middot; [General guidance](https://dhp.uz/fhir/core/en/general-guidance.html)
