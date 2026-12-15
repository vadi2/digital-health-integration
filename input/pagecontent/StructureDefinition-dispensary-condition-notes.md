### Quick Start

Common API interactions for this profile. Requests require a JWT access token - see [Security and authentication](https://dhp.uz/fhir/core/en/api-access.html#security). `[base]` is the [FHIR server base URL](https://dhp.uz/fhir/core/en/api-access.html#endpoints); `|` separates a code system from its value and must be URL-encoded as `%7C`.

**Read a condition by server id, and its earlier versions**

```
GET [base]/Condition/[id]
GET [base]/Condition/[id]/_history
```

**Search**

```
GET [base]/Condition?patient=Patient/[id]&_profile=https://dhp.uz/fhir/integrations/StructureDefinition/dispensary-condition
GET [base]/Condition?patient=Patient/[id]&code=http://hl7.org/fhir/sid/icd-10|I21.9
GET [base]/Condition?patient=Patient/[id]&clinical-status=active
GET [base]/EpisodeOfCare?patient=Patient/[id]&status=active
```

The first query returns the patient's dispensary diagnoses and the second checks for one diagnosis. The last query returns the patient's active episodes of care; a dispensary observation points to its diagnosis in `diagnosis.condition`.

Condition has no search parameter for the course or episodicity extensions; read them from the returned conditions.

**Create a condition**

```
POST [base]/Condition
{
  "resourceType": "Condition",
  "meta": { "profile": [ "https://dhp.uz/fhir/integrations/StructureDefinition/dispensary-condition" ] },
  "extension": [ { "url": "http://hl7.org/fhir/StructureDefinition/condition-diseaseCourse",
                   "valueCodeableConcept": { ... } } ],
  "clinicalStatus": { ... },
  "code": { "coding": [ { "system": "http://hl7.org/fhir/sid/icd-10", "code": "I21.9" } ] },
  "subject": { "reference": "Patient/[id]" },
  ...
}
```

**Update a condition** (for example, when the disease goes into remission)

```
PUT [base]/Condition/[id]
If-Match: W/"2"   # the ETag from your last read; 412 if it changed since
{
  "resourceType": "Condition",
  "id": "[id]",
  "meta": { "profile": [ "https://dhp.uz/fhir/integrations/StructureDefinition/dispensary-condition" ] },
  "clinicalStatus": { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/condition-clinical",
                                    "code": "remission" } ] },
  ...
}
```

See the [CapabilityStatement](https://dhp.uz/fhir/core/en/CapabilityStatement-DHPCapabilityStatement.html#Condition1-15) for the full list of supported search parameters.

### Related

- [UZ Core Condition](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-condition.html) &middot; [UZ Core EpisodeOfCare](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-episodeofcare.html)
- [condition-diseaseCourse](https://hl7.org/fhir/extensions/StructureDefinition-condition-diseaseCourse.html) &middot; [Dispensary Disease Episodicity](StructureDefinition-dispensary-disease-episodicity.html) &middot; [DMED to DHP ConceptMap](ConceptMap-dmed-dispensary-disease-nature-to-dhp.html)
- [Must Support](https://dhp.uz/fhir/core/en/must-support.html) &middot; [General guidance](https://dhp.uz/fhir/core/en/general-guidance.html)
