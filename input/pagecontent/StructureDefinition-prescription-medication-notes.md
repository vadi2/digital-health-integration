### Quick Start {#quick-start}

Common API interactions for this profile. Requests require a JWT access token - see [Security and authentication](https://dhp.uz/fhir/core/en/api-access.html#security). `[base]` is the [FHIR server base URL](https://dhp.uz/fhir/core/en/api-access.html#endpoints); `|` separates a code system from its value and must be URL-encoded as `%7C`.

**Read a medicine by server id, and its earlier versions**

```http
GET [base]/Medication/[id]
GET [base]/Medication/[id]/_history
```

**Search**

```http
GET [base]/Medication?identifier=https://dhp.uz/fhir/core/sid/prd/uz/dmed-medication%7C[value]
GET [base]/Medication?identifier=https://uzpharminfo.uz/boxGroupId%7C[value]&lot-number:missing=true
GET [base]/Medication?identifier=https://uzpharminfo.uz/boxGroupId%7C[value]&lot-number=[lot]
GET [base]/Medication?code=https://terminology.dhp.uz/fhir/core/CodeSystem/inn-medication-name-cs%7C005325
```

**Create the medicine of a prescription**

```http
POST [base]/Medication
Content-Type: application/fhir+json
If-None-Exist: identifier=https://uzpharminfo.uz/boxGroupId%7C102345&lot-number:missing=true
```

```json
{
  "resourceType": "Medication",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-medication"
    ],
    "source": "https://dhp.uz/fhir/source/dmed"
  },
  "language": "en",
  "identifier": [
    {
      "use": "official",
      "system": "https://dhp.uz/fhir/core/sid/prd/uz/dmed-medication",
      "value": "48210"
    },
    {
      "system": "https://uzpharminfo.uz/boxGroupId",
      "value": "102345"
    }
  ],
  "code": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inn-medication-name-cs",
        "code": "005325",
        "display": "paracetamol"
      }
    ]
  },
  "status": "active",
  "doseForm": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-doseform-cs",
        "code": "TAB101",
        "display": "tablets"
      }
    ]
  }
}
```

**Create a dispensed batch**

```http
POST [base]/Medication
Content-Type: application/fhir+json
If-None-Exist: identifier=https://uzpharminfo.uz/boxGroupId%7C102345&lot-number=PCM-0926
```

```json
{
  "resourceType": "Medication",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-medication"
    ],
    "source": "https://dhp.uz/fhir/source/dmed"
  },
  "language": "en",
  "identifier": [
    {
      "use": "official",
      "system": "https://dhp.uz/fhir/core/sid/prd/uz/dmed-medication",
      "value": "48210"
    },
    {
      "system": "https://uzpharminfo.uz/boxGroupId",
      "value": "102345"
    }
  ],
  "code": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inn-medication-name-cs",
        "code": "005325",
        "display": "paracetamol"
      }
    ]
  },
  "status": "active",
  "doseForm": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-doseform-cs",
        "code": "TAB101",
        "display": "tablets"
      }
    ]
  },
  "batch": {
    "lotNumber": "PCM-0926",
    "expirationDate": "2028-08-31"
  }
}
```

The registry product and its batches carry the same identifiers, so the condition also checks the lot number: `lot-number:missing=true` matches only the product, and `lot-number=[lot]` only that batch. Every dispense of the batch then references the same Medication. `If-None-Exist` makes the create conditional on the business identifier: when a resource with that identifier already exists, the server does not create a second one, so a repeated delivery is safe. In a transaction Bundle the same query goes in `entry.request.ifNoneExist`, as in the [prescription transaction](Bundle-example-prescription-transaction.html).

See the [CapabilityStatement](https://dhp.uz/fhir/core/en/CapabilityStatement-DHPCapabilityStatement.html) for the full list of supported search parameters.

### Related

- [UZ Core Medication](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-medication.html) &middot; [Prescription MedicationRequest](StructureDefinition-prescription-medicationrequest.html) &middot; [Prescription Provenance](StructureDefinition-prescription-provenance.html) &middot; [Prescription MedicationDispense](StructureDefinition-prescription-medicationdispense.html) &middot; [Prescription MedicationAdministration](StructureDefinition-prescription-medicationadministration.html)
- [Choosing the medicine](prescription.html#choosing-the-medicine) &middot; [Sending the data](prescription.html#sending-the-data)
- [Must Support](https://dhp.uz/fhir/core/en/must-support.html) &middot; [General guidance](https://dhp.uz/fhir/core/en/general-guidance.html)
