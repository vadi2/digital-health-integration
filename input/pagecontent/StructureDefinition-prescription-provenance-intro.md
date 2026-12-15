Prescription Provenance records the doctor's signature of one version of a prescription. It derives from base Provenance rather than [UZ Core Provenance](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-provenance.html), because UZ Core Provenance does not yet allow a MedicationRequest as `target`, and it keeps the UZ Core activity binding. It is sent with the [Prescription MedicationRequest](StructureDefinition-prescription-medicationrequest.html) when the prescription is signed, and again with a new Provenance when it is signed after an edit; status changes and approvals are not recorded here. [Signing the prescription](prescription.html#signing-the-prescription) shows how the signature data maps to this profile.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](https://dhp.uz/fhir/core/en/must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each Prescription Provenance Must Have

Each Provenance must have:

- `meta.source` set to `https://dhp.uz/fhir/source/dmed`, optionally followed by a `#` fragment;
- the signed resource in `target`;
- when the signing happened (`occurredDateTime`) and when it was recorded (`recorded`);
- the activity (`activity`) from the [UZ Core provenance activity types](https://dhp.uz/fhir/core/en/ValueSet-provenance-activity-types-vs.html);
- the patient (`patient`);
- at least one `agent` with its `type` and the [PractitionerRole](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-practitioner-role.html) in `who`.

When a `signature` is sent, it must have its `type`, `when`, `who`, `targetFormat`, `sigFormat` and `data`.

#### Each Prescription Provenance Must Support

- the signed prescription (`target`);
- when the signing happened and was recorded (`occurredDateTime`, `recorded`);
- the activity (`activity`) and the patient (`patient`);
- the signer and their role (`agent.type`, `agent.who`);
- the digital signature (`signature`), with its type, time, signer, formats and data.

### Building the JSON, step by step

The examples below go from the smallest valid Provenance to a complete signature. The complete reference instance is the [prescription signature](Provenance-example-prescription-signature.html).

#### The smallest Prescription Provenance

The profile requires the signed resource, the times, the activity, the patient and the author, and every resource names its profile in `meta.profile`. This much passes validation:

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

`LA` (legally authenticated) is the activity for a signed prescription, and the agent type `author` marks the prescribing doctor.

#### A signed prescription

The doctor signs the prescription a minute after writing it:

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

The signature covers the FHIR JSON of the prescription (`targetFormat`) and is a JSON Web Signature (`sigFormat` `application/jose`); `data` carries it in Base64. A signature belongs to one version of the prescription: when the doctor edits and signs it again, send a new Provenance.

For example API calls, see the [Quick Start](#quick-start) at the bottom of this page.
