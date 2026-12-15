### Quick Start {#quick-start}

Common API interactions for this profile. Requests require a JWT access token - see [Security and authentication](https://dhp.uz/fhir/core/en/api-access.html#security). `[base]` is the [FHIR server base URL](https://dhp.uz/fhir/core/en/api-access.html#endpoints); `|` separates a code system from its value and must be URL-encoded as `%7C`.

**Read a dispense by server id, and its earlier versions**

```http
GET [base]/MedicationDispense/[id]
GET [base]/MedicationDispense/[id]/_history
```

**Search**

```http
GET [base]/MedicationDispense?identifier=https://dhp.uz/fhir/core/sid/doc/uz/dmed-dispense%7C[value]
GET [base]/MedicationDispense?prescription=MedicationRequest/[id]
GET [base]/MedicationDispense?patient=Patient/[id]&status=completed
GET [base]/MedicationDispense?performer=PractitionerRole/[id]&whenhandedover=ge2026-09-01
GET [base]/MedicationDispense?identifier=https://mobile-api.aslbelgisi.uz/marking%7C[code]
# All dispenses of a product: first its batch Medications by GTIN...
GET [base]/Medication?identifier=https://mobile-api.aslbelgisi.uz/gtin%7C[gtin]&_elements=id
# ...then the dispenses of any of those batches
GET [base]/MedicationDispense?medication=Medication/[id1],Medication/[id2]
```

One GTIN can have several batch Medications, one per batch, so list every id the first search returns. The GTIN and marking code searches trace a product or package to its dispenses; they do not identify a dispense.

**Create a dispense**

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

`If-None-Exist` makes the create conditional on the business identifier: when a resource with that identifier already exists, the server does not create a second one, so a repeated delivery is safe. In a transaction Bundle the same query goes in `entry.request.ifNoneExist`, as in the [dispense transaction](Bundle-example-prescription-dispense-transaction.html). Make the create conditional on the dispense identifier only, never on a marking code: marking codes may be missing, and an erroneous dispense and its replacement can share one.

**Mark a dispense recorded by mistake**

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

`If-Match` carries the ETag from your last read; the server answers `412 Precondition Failed` if the resource changed since. Set the ChargeItem with the same identifier to `entered-in-error` as well.

See the [CapabilityStatement](https://dhp.uz/fhir/core/en/CapabilityStatement-DHPCapabilityStatement.html) for the full list of supported search parameters.

### Related

- [UZ Core MedicationDispense](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-medication-dispense.html) &middot; [Prescription MedicationRequest](StructureDefinition-prescription-medicationrequest.html) &middot; [Prescription Medication](StructureDefinition-prescription-medication.html) &middot; [Prescription Provenance](StructureDefinition-prescription-provenance.html) &middot; [Prescription MedicationAdministration](StructureDefinition-prescription-medicationadministration.html)
- [Dispensing the medicine](prescription.html#dispensing-the-medicine) &middot; [Sending the data](prescription.html#sending-the-data)
- [Must Support](https://dhp.uz/fhir/core/en/must-support.html) &middot; [General guidance](https://dhp.uz/fhir/core/en/general-guidance.html)
