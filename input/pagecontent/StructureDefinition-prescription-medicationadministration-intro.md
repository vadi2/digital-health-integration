Prescription MedicationAdministration records a dose that a nurse or another member of staff gave a patient during a treatment course, at a clinic or in hospital. It builds on [UZ Core MedicationAdministration](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-medicationadministration.html). Administrations do not depend on electronic prescriptions, so `request` is not used, and self-administration at home is not recorded. Each administration carries the treatment course and course order identifiers, and references the course [CarePlan](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-careplan.html) in `basedOn` and the appointment [Encounter](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-encounter.html) when the DHP has them. The medicine is the [Prescription Medication](StructureDefinition-prescription-medication.html) of the ward stock item it was taken from. [Administering the medicine](prescription.html#administering-the-medicine) shows how the administration data maps to this profile.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](https://dhp.uz/fhir/core/en/must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each Prescription MedicationAdministration Must Have

Each administration must have:

- `meta.source` set to `https://dhp.uz/fhir/source/dmed`, optionally followed by a `#` fragment;
- three identifiers, each with its fixed `system` and a `value`: the administration (with `use` `official`), the treatment course and the course order;
- a `status`, the `medication` and the [Patient](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-patient.html) (`subject`);
- when the dose was given (`occurenceDateTime`) and recorded (`recorded`);
- who gave it (`performer.actor`, a [PractitionerRole](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-practitioner-role.html));
- the `dosage` with the dose (`value`, `unit`, `system` and `code`) and a `route`, or a `method` for the two administration methods that have no route.

#### Each Prescription MedicationAdministration Must Support

- the administration, treatment course and course order identifiers (`identifier`);
- the status and, for a dose not given, the reason (`status`, `statusReason`);
- the medicine (`medication`), the patient (`subject`), the treatment course (`basedOn`) and the appointment (`encounter`);
- when the dose was given and recorded (`occurenceDateTime`, `recorded`) and who gave it (`performer`);
- the dosage: its text, route, method and dose (`dosage`).

### Building the JSON, step by step

The examples below go from the smallest valid administration to a complete one. The complete reference instances are the [administered dose](MedicationAdministration-example-prescription-administration.html) and the [dose not given](MedicationAdministration-example-prescription-administration-not-done.html).

#### The smallest Prescription MedicationAdministration

The profile requires the three identifiers, the medicine, the patient, the times, the performer, the dose and a route or method, and every resource names its profile in `meta.profile`. This much passes validation:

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

`occurenceDateTime` is the R5 spelling of the element. `performer.actor` is a `CodeableReference`, so the PractitionerRole sits under `reference`.

#### A dose given in a treatment course

A nurse gives the patient one paracetamol tablet by mouth on the first day of a treatment course started at an outpatient appointment:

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
  "basedOn": [
    {
      "reference": "CarePlan/example-prescription-treatment-course",
      "display": "Treatment course"
    }
  ],
  "status": "completed",
  "medication": {
    "concept": {
      "coding": [
        {
          "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inn-medication-name-cs",
          "code": "005325",
          "display": "paracetamol"
        }
      ]
    },
    "reference": {
      "reference": "Medication/example-prescription-course-medication"
    }
  },
  "subject": {
    "reference": "Patient/example-prescription-patient",
    "display": "Example patient"
  },
  "encounter": {
    "reference": "Encounter/example-prescription-appointment"
  },
  "occurenceDateTime": "2026-09-18T08:00:00+05:00",
  "recorded": "2026-09-18T08:01:00+05:00",
  "performer": [
    {
      "actor": {
        "reference": {
          "reference": "PractitionerRole/example-nurse-role",
          "display": "Example nurse"
        }
      }
    }
  ],
  "dosage": {
    "text": "One tablet administered orally",
    "route": {
      "coding": [
        {
          "system": "http://snomed.info/sct",
          "code": "26643006",
          "display": "Oral route"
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

`medication` carries both the INN code and the ward stock Medication. `basedOn` and `encounter` are filled because the course was started at an outpatient appointment and the DHP has its CarePlan and Encounter; for other courses only the identifiers link the administrations. When the administration method names a method rather than a route, its code goes in `dosage.method` together with the route. A dose that was not given has the status `not-done` and the reason in `statusReason`, as in the [dose not given](MedicationAdministration-example-prescription-administration-not-done.html) example.

For example API calls, see the [Quick Start](#quick-start) at the bottom of this page.
