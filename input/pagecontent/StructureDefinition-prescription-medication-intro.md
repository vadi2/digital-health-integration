Prescription Medication is the medicine of the Prescription integration: the registry product a prescription orders, the batch a pharmacy hands over, or the ward stock item a nurse administers from. It builds on [UZ Core Medication](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-medication.html). `code` is the UZ Core INN code, or the WHO ATC code when UZ Core has no INN for the medicine, and the dose form is a UZ Core dose form code. A [Prescription MedicationRequest](StructureDefinition-prescription-medicationrequest.html) references the registry product, a [Prescription MedicationDispense](StructureDefinition-prescription-medicationdispense.html) references a separate Medication of the batch handed over, shared by all dispenses of that batch, and a [Prescription MedicationAdministration](StructureDefinition-prescription-medicationadministration.html) references the ward stock item. [Choosing the medicine](prescription.html#choosing-the-medicine) shows how the medicine data maps to this profile.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](https://dhp.uz/fhir/core/en/must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each Prescription Medication Must Have

Each medicine must have a `code`, a `status` and a dose form (`doseForm`). When the source medicine identifier is sent, it has `use` `official`, the fixed `system` and a `value`.

#### Each Prescription Medication Must Support

- the source medicine identifier and the Pharmaceutical Committee registry identifier (`identifier`);
- the INN or ATC code of the medicine (`code`);
- the status (`status`) and the dose form (`doseForm`).

The Must Support elements inherited from UZ Core Medication, such as the ingredients of a combination product and the batch, apply as well.

### Building the JSON, step by step

The examples below go from the smallest valid medicine to a registry product and a dispensed batch. The complete reference instances are the [registry product](Medication-example-prescription-medication.html), the [reimbursed product](Medication-example-prescription-reimbursement-medication.html), the [dispensed batch](Medication-example-prescription-medication-batch.html) and the [ward stock item](Medication-example-prescription-course-medication.html).

#### The smallest Prescription Medication

The profile requires `code`, `status` and `doseForm`, and every resource names its profile in `meta.profile`. This much passes validation:

```json
{
  "resourceType": "Medication",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-medication"
    ]
  },
  "code": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inn-medication-name-cs",
        "code": "005325"
      }
    ]
  },
  "status": "active",
  "doseForm": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-doseform-cs",
        "code": "TAB101"
      }
    ]
  }
}
```

The code is the UZ Core INN code for paracetamol and `TAB101` is the UZ Core dose form for tablets.

#### A registry product

The medicine a doctor chooses for a prescription is a Pharmaceutical Committee registry product:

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

The first identifier is the source system's medicine number and the second the registry box group identifier, which UZ Core defines. `meta.source` names the source system, as on the other prescription resources. The displays are in English, so the resource sets `language` to `en`. A combination product gets its ATC code in `code` and each component its own INN in `ingredient.item`.

#### A dispensed batch

The batch a pharmacy hands over is a separate Medication with the same product data and the batch:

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
    },
    {
      "system": "https://mobile-api.aslbelgisi.uz/gtin",
      "value": "09506000134352"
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

All dispenses of one batch reference the same Medication: find it by the registry identifier and lot number before creating a new one. The [ward stock item](Medication-example-prescription-course-medication.html) used in a treatment course is built the same way, with the ward stock identifier instead of the registry identifiers.

For example API calls, see the [Quick Start](#quick-start) at the bottom of this page.
