Prescription MedicationRequest is one prescribed medicine on an electronic outpatient prescription, either an ordinary prescription or a reimbursement prescription covered by the State Health Insurance Fund programme. It builds on [UZ Core MedicationRequest](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-medicationrequest.html) and is sent once the doctor has signed the prescription, so `draft` is not used. The prescription names the [Patient](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-patient.html), the prescribing [PractitionerRole](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-practitioner-role.html) and the [Prescription Medication](StructureDefinition-prescription-medication.html) it orders; a reimbursement prescription also gives the diagnosis in `reason`. The doctor's signature is a separate [Prescription Provenance](StructureDefinition-prescription-provenance.html), and each pharmacy handover is a [Prescription MedicationDispense](StructureDefinition-prescription-medicationdispense.html) that points back to the prescription. [Writing a prescription](prescription.html#writing-a-prescription) shows how the prescription data maps to this profile, and [Prescription statuses](prescription.html#prescription-statuses) gives the status of each workflow state.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](https://dhp.uz/fhir/core/en/must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each Prescription MedicationRequest Must Have

Each prescription must have:

- `meta.source` set to `https://dhp.uz/fhir/source/dmed`, optionally followed by a `#` fragment;
- the prescription number in `identifier`, with `use` `official`, `type` `PLAC` and the fixed prescription number `system`;
- a `status`, the intent `order` and the `outpatient` category;
- the `medication`, the patient (`subject`), the time the prescription was written (`authoredOn`) and the prescriber (`requester`);
- the course dates (`effectiveDosePeriod` with `start` and `end`);
- at least one `dosageInstruction` with `timing.repeat.frequency`, `period` and `periodUnit`, a dose quantity with `value`, `unit`, `system` and `code`, and either a `route` or, when the prescribed route names a method rather than a route, a `method`;
- `dispenseRequest` with the quantity to dispense, the expected supply duration in UCUM days (`d`, at most 90) and the validity of the prescription (`validityPeriod` with `start` and `end`).

A reimbursement prescription also carries the reimbursable order category `rembr-0001-00001` and must have a `reason`.

#### Each Prescription MedicationRequest Must Support

- the prescription number and the prescription UUID (`identifier`);
- the status, why it changed and when (`status`, `statusReason`, `statusChanged`);
- the outpatient and reimbursement categories (`category`);
- the medicine (`medication`), the patient (`subject`) and the appointment the prescription was written in (`encounter`);
- when and by whom the prescription was written (`authoredOn`, `requester`) and the trustee who may collect the medicine (the UZ Core trustee extension);
- the clinical reason or diagnosis (`reason`) and, for a reimbursement prescription, the funding decision (`insurance`);
- the course dates (`effectiveDosePeriod`) and the dosage: instructions for the patient (`patientInstruction`), frequency, course length (`boundsDuration`), route or method and dose;
- the quantity to dispense, the expected supply duration and the validity of the prescription (`dispenseRequest`).

### Building the JSON, step by step

The examples below go from the smallest valid prescription to a complete ordinary prescription and then show what a reimbursement prescription adds. The complete reference instances are the [ordinary](MedicationRequest-example-ordinary-prescription.html), [reimbursement](MedicationRequest-example-reimbursement-prescription.html), [returned for revision](MedicationRequest-example-prescription-on-hold.html), [cancelled](MedicationRequest-example-prescription-cancelled.html) and [renewed](MedicationRequest-example-prescription-renewed.html) prescriptions.

#### The smallest Prescription MedicationRequest

The profile requires the prescription number, the outpatient category, the course dates, one dosage instruction and the dispense request, and every resource names its profile in `meta.profile`. This much passes validation:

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

`medication` is a `CodeableReference`, so the reference to the Medication sits under `reference`. Doses and quantities use the UZ Core `piece` unit; the supply duration is in UCUM days and may not exceed 90. The prescription number has the fixed `PLAC` type because the doctor's system assigns it.

#### An ordinary prescription

A family doctor prescribes paracetamol, one tablet three times a day for 30 days, for knee osteoarthritis:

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
    },
    {
      "use": "secondary",
      "system": "https://dhp.uz/fhir/core/sid/doc/uz/dmed-prescription-uuid",
      "value": "8fe0325e-79bb-4f0c-9e8a-3f47523578d1"
    }
  ],
  "status": "active",
  "intent": "order",
  "category": [
    {
      "coding": [
        {
          "system": "http://terminology.hl7.org/CodeSystem/medicationrequest-admin-location",
          "code": "outpatient",
          "display": "Outpatient"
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
    "reference": "Patient/example-prescription-patient",
    "display": "Example patient"
  },
  "authoredOn": "2026-09-17T09:00:00+05:00",
  "requester": {
    "reference": "PractitionerRole/example-prescriber-role",
    "display": "Family doctor"
  },
  "reason": [
    {
      "concept": {
        "coding": [
          {
            "system": "http://hl7.org/fhir/sid/icd-10",
            "code": "M17.9",
            "display": "Gonarthrosis, unspecified"
          }
        ]
      },
      "reference": {
        "reference": "Condition/example-prescription-condition",
        "display": "Clinical indication"
      }
    }
  ],
  "effectiveDosePeriod": {
    "start": "2026-09-17",
    "end": "2026-10-16"
  },
  "dosageInstruction": [
    {
      "patientInstruction": "Take one tablet three times a day for 30 days.",
      "timing": {
        "repeat": {
          "boundsDuration": {
            "value": 30,
            "unit": "day",
            "system": "http://unitsofmeasure.org",
            "code": "d"
          },
          "frequency": 3,
          "period": 1,
          "periodUnit": "d"
        }
      },
      "route": {
        "coding": [
          {
            "system": "http://snomed.info/sct",
            "code": "26643006",
            "display": "Oral route"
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

`reason` gives the ICD-10 diagnosis and the patient's [Condition](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-condition.html). The course length (`boundsDuration`) and course dates (`effectiveDosePeriod`) are kept apart from the validity of the prescription (`dispenseRequest.validityPeriod`), which is longer, so the patient has time to collect the medicine. The prescription UUID is a second, `secondary` identifier.

#### A reimbursement prescription

A [reimbursement prescription](MedicationRequest-example-reimbursement-prescription.html) is built the same way. It adds the reimbursable order code to `category` and must give the diagnosis that makes the patient eligible in `reason`; these are the elements that differ:

```json
{
  "category": [
    {
      "coding": [
        {
          "system": "http://terminology.hl7.org/CodeSystem/medicationrequest-admin-location",
          "code": "outpatient",
          "display": "Outpatient"
        }
      ]
    },
    {
      "coding": [
        {
          "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-request-order-type-cs",
          "code": "rembr-0001-00001",
          "display": "Reimburseable Order"
        }
      ]
    }
  ],
  "reason": [
    {
      "reference": {
        "reference": "Condition/example-reimbursement-condition",
        "display": "Diagnosis covered by the reimbursement programme"
      }
    }
  ]
}
```

When the reviewer returns the prescription to the doctor, its status becomes `on-hold` with the reason in `statusReason.text`; a cancelled prescription has `cancelled`, a coded `statusReason` and the time of the change in `statusChanged`. The Reimbursement integration's funding decision is added to `insurance` later and does not change the status.

For example API calls, see the [Quick Start](#quick-start) at the bottom of this page.
