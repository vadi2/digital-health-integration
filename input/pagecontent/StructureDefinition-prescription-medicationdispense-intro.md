Prescription MedicationDispense is one handover of medicine by a pharmacy against an electronic prescription, or the pharmacy's refusal to dispense. It builds on [UZ Core MedicationDispense](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-medication-dispense.html). It points to the [Prescription MedicationRequest](StructureDefinition-prescription-medicationrequest.html) in `authorizingPrescription` and to the [Prescription Medication](StructureDefinition-prescription-medication.html) of the batch handed over. An ordinary prescription may be dispensed in parts, so it can have several dispenses; a reimbursement prescription is dispensed in full. The sale amount of each dispense is a separate [UZ Core ChargeItem](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-chargeitem.html) with the same identifier. [Dispensing the medicine](prescription.html#dispensing-the-medicine) shows how the dispense data maps to this profile.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](https://dhp.uz/fhir/core/en/must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each Prescription MedicationDispense Must Have

Each dispense must have:

- `meta.source` set to `https://dhp.uz/fhir/source/dmed`, optionally followed by a `#` fragment;
- the dispense identifier in `identifier`, with `use` `official` and the fixed dispense `system`;
- a `status`, the `medication` and the patient (`subject`);
- the pharmacist (`performer.actor`), the prescription (`authorizingPrescription`) and when the dispense was recorded (`recorded`).

A `completed` dispense must also have the quantity (`value`, `unit`, `system` and `code`), the handover time (`whenHandedOver`) and the `receiver`. A `declined` dispense must have a `notPerformedReason` and no `whenHandedOver`. A package marking code, when sent, has its fixed `system` and a `value` and no `use`.

#### Each Prescription MedicationDispense Must Support

- the dispense identifier and the marking codes of the packages handed over (`identifier`);
- the status (`status`) and the outpatient category (`category`);
- the medicine (`medication`), the patient (`subject`) and the pharmacist (`performer`);
- the prescription (`authorizingPrescription`);
- the quantity handed over (`quantity`), when the dispense was recorded and handed over (`recorded`, `whenHandedOver`) and who received it (`receiver`).

### Building the JSON, step by step

The examples below go from the smallest valid completed dispense to a complete one and then a declined dispense. The complete reference instances are the [completed dispense](MedicationDispense-example-prescription-dispense.html) and the [declined dispense](MedicationDispense-example-prescription-dispense-declined.html).

#### The smallest Prescription MedicationDispense

A completed dispense needs, besides the identifier, medicine, patient, pharmacist and prescription, the quantity, handover time and receiver, and every resource names its profile in `meta.profile`. This much passes validation:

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

`authorizingPrescription` names exactly one prescription. The quantity uses the UZ Core `piece` unit, like the prescription.

#### A completed dispense

The pharmacist hands over 80 of the 90 prescribed tablets from one batch; the rest can be dispensed later:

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
    },
    {
      "system": "https://mobile-api.aslbelgisi.uz/marking",
      "value": "010950600013435221DEMO-PACK-001"
    },
    {
      "system": "https://mobile-api.aslbelgisi.uz/marking",
      "value": "010950600013435221DEMO-PACK-002"
    }
  ],
  "status": "completed",
  "category": [
    {
      "coding": [
        {
          "system": "http://hl7.org/fhir/medicationdispense-admin-location",
          "code": "outpatient",
          "display": "Outpatient"
        }
      ]
    }
  ],
  "medication": {
    "reference": {
      "reference": "Medication/example-prescription-medication-batch"
    }
  },
  "subject": {
    "reference": "Patient/example-prescription-patient",
    "display": "Example patient"
  },
  "performer": [
    {
      "actor": {
        "reference": "PractitionerRole/example-pharmacist-role",
        "display": "Example pharmacist"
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
      "reference": "Patient/example-prescription-patient",
      "display": "Example patient"
    }
  ]
}
```

Each marking code identifies one package handed over, and the product GTIN is on the batch Medication. Only the dispense identifier identifies the dispense: do not use the marking codes or the batch to update or deduplicate dispenses. Marking codes may be missing, so a dispense is not rejected without them and the quantity is not derived from them. A dispense recorded by mistake is set to `entered-in-error` together with its ChargeItem.

#### A declined dispense

When the pharmacy cannot dispense, it sends a `declined` dispense with the reason and no handover:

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
      "value": "DISP-A00012076-02"
    }
  ],
  "status": "declined",
  "notPerformedReason": {
    "concept": {
      "coding": [
        {
          "system": "http://hl7.org/fhir/CodeSystem/medicationdispense-status-reason",
          "code": "frr04",
          "display": "Product unavailable"
        }
      ]
    }
  },
  "medication": {
    "reference": {
      "reference": "Medication/example-prescription-medication"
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
  "recorded": "2026-09-19T09:15:00+05:00"
}
```

For example API calls, see the [Quick Start](#quick-start) at the bottom of this page.
