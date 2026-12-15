### Quick Start {#quick-start}

Common API interactions for this profile. Requests require a JWT access token - see [Security and authentication](https://dhp.uz/fhir/core/en/api-access.html#security). `[base]` is the [FHIR server base URL](https://dhp.uz/fhir/core/en/api-access.html#endpoints); `|` separates a code system from its value and must be URL-encoded as `%7C`.

**Read a signature by server id**

```http
GET [base]/Provenance/[id]
```

**Search**

```http
GET [base]/Provenance?target=MedicationRequest/[id]
GET [base]/Provenance?patient=Patient/[id]&recorded=ge2026-09-01
GET [base]/Provenance?agent=PractitionerRole/[id]
GET [base]/MedicationRequest?identifier=https://dhp.uz/fhir/core/sid/doc/uz/dmed-prescription%7C[number]&_revinclude=Provenance:target
```

**Record a signature**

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

Send the Provenance in the same transaction Bundle as the prescription version it signs, with `target` pointing to the prescription's `fullUrl`, as in the [prescription transaction](Bundle-example-prescription-transaction.html). A Provenance has no business identifier and is not updated: signing an edited prescription records a new Provenance.

The search parameters are those of [FHIR R5 Provenance](https://hl7.org/fhir/R5/provenance.html#search).

### Related

- [UZ Core Provenance](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-provenance.html) &middot; [Prescription MedicationRequest](StructureDefinition-prescription-medicationrequest.html) &middot; [Prescription Medication](StructureDefinition-prescription-medication.html) &middot; [Prescription MedicationDispense](StructureDefinition-prescription-medicationdispense.html) &middot; [Prescription MedicationAdministration](StructureDefinition-prescription-medicationadministration.html)
- [Signing the prescription](prescription.html#signing-the-prescription) &middot; [Sending the data](prescription.html#sending-the-data)
- [Must Support](https://dhp.uz/fhir/core/en/must-support.html) &middot; [General guidance](https://dhp.uz/fhir/core/en/general-guidance.html)
