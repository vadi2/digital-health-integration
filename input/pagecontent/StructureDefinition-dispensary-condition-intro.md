Dispensary Condition is the diagnosis for which a patient is placed under dispensary observation. It is a [UZ Core Condition](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-condition.html) that the dispensary observation [EpisodeOfCare](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-episodeofcare.html) points to in `diagnosis.condition`, with the `final` diagnosis use. The nature of the disease that DMED sends as `disease_nature` goes in one of two extensions: acute and subacute are the course of the disease, sent in the HL7 [condition-diseaseCourse](https://hl7.org/fhir/extensions/StructureDefinition-condition-diseaseCourse.html) extension, while first detected in the patient's life or in the current year go in the [Dispensary Disease Episodicity](StructureDefinition-dispensary-disease-episodicity.html) extension. Both use SNOMED CT where it has the concept, and only "first in the current year" keeps the local code `chr-0128-0005`. A `disease_nature` of `unspecified` sends neither extension. The [DMED to DHP ConceptMap](ConceptMap-dmed-dispensary-disease-nature-to-dhp.html) gives the code for each DMED value.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](https://dhp.uz/fhir/core/en/must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each Dispensary Condition Must Have

Each condition must have a clinical status (`clinicalStatus`) and the patient (`subject`).

#### Each Dispensary Condition Must Support

- the course of the disease (`condition-diseaseCourse`: acute / subacute);
- whether the disease was detected for the first time in the patient's life or in the current year (`dispensary-disease-episodicity`);
- the clinical status (active / recurrence / relapse / inactive / remission / resolved) and verification status of the diagnosis;
- the diagnosis (`code`, an ICD-10 code), its severity, the body site and the diagnosis type;
- the patient (`subject`) and the encounter where the diagnosis was made (`encounter`);
- when the disease started and ended (`onset[x]`, `abatement[x]`) and when it was recorded (`recordedDate`);
- who took part in recording the diagnosis (`participant`) and any notes (`note`).

### Building the JSON, step by step

The examples below go from the smallest valid condition to one with each extension. Each one validates against this profile. The complete reference instances are the [acute myocardial infarction](Condition-example-dispensary-condition.html), the [hypertension first detected this year](Condition-example-dispensary-condition-first-this-year.html) and the [dispensary observation EpisodeOfCare](EpisodeOfCare-example-dispensary-episode-of-care.html) that points to the first one.

#### The smallest Dispensary Condition

The base resource requires `clinicalStatus` and `subject`, and every resource names its profile in `meta.profile`. A condition DMED sent with `disease_nature` = `unspecified` looks like this:

```json
{
  "resourceType": "Condition",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/dispensary-condition"] },
  "clinicalStatus": { "coding": [ {
    "system": "http://terminology.hl7.org/CodeSystem/condition-clinical",
    "code": "active"
  } ] },
  "code": { "coding": [ { "system": "http://hl7.org/fhir/sid/icd-10", "code": "I21.9" } ] },
  "subject": { "reference": "Patient/[id]" },
  "recordedDate": "2026-06-17"
}
```

#### An acute or subacute disease

Acute and subacute are the course of the disease, so they go in the HL7 `condition-diseaseCourse` extension as SNOMED CT: `424124008` for acute and `19939008` for subacute.

```json
{
  "resourceType": "Condition",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/dispensary-condition"] },
  "extension": [ {
    "url": "http://hl7.org/fhir/StructureDefinition/condition-diseaseCourse",
    "valueCodeableConcept": { "coding": [ { "system": "http://snomed.info/sct", "code": "424124008" } ] }
  } ],
  "clinicalStatus": { "coding": [ {
    "system": "http://terminology.hl7.org/CodeSystem/condition-clinical",
    "code": "active"
  } ] },
  "code": { "coding": [ { "system": "http://hl7.org/fhir/sid/icd-10", "code": "I21.9" } ] },
  "subject": { "reference": "Patient/[id]" },
  "recordedDate": "2026-06-17"
}
```

#### A disease detected for the first time

A disease detected for the first time in the patient's life goes in the Dispensary Disease Episodicity extension as SNOMED CT `255217005`. SNOMED CT has no concept for the current year, so a disease detected for the first time this year keeps the local code `chr-0128-0005`:

```json
{
  "resourceType": "Condition",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/dispensary-condition"] },
  "extension": [ {
    "url": "https://dhp.uz/fhir/integrations/StructureDefinition/dispensary-disease-episodicity",
    "valueCodeableConcept": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/dispensary-disease-nature-cs",
      "code": "chr-0128-0005"
    } ] }
  } ],
  "clinicalStatus": { "coding": [ {
    "system": "http://terminology.hl7.org/CodeSystem/condition-clinical",
    "code": "active"
  } ] },
  "code": { "coding": [ { "system": "http://hl7.org/fhir/sid/icd-10", "code": "I10" } ] },
  "subject": { "reference": "Patient/[id]" },
  "recordedDate": "2026-09-02"
}
```

For example API calls, see the [Quick Start](#quick-start) at the bottom of this page.
