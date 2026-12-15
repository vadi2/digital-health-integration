### Quick Start {#quick-start}

Common API interactions for this profile. Requests require a JWT access token - see [Security and authentication](https://dhp.uz/fhir/core/en/api-access.html#security). `[base]` is the [FHIR server base URL](https://dhp.uz/fhir/core/en/api-access.html#endpoints); `|` separates a code system from its value and must be URL-encoded as `%7C`.

**Read a result by server id**

```
GET [base]/Observation/[id]
```

**Search**

```
GET [base]/Observation?identifier=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-result%7C[value]
GET [base]/Observation?specimen=Specimen/[id]
GET [base]/Observation?subject=Location/[id]&component-code=https://terminology.dhp.uz/fhir/integrations/CodeSystem/sanitary-lab-indicator-cs%7Csanind-0001-00413
GET [base]/Observation?based-on=ServiceRequest/[id]
```

**Create a result**

```
POST [base]/Observation
```

**Link the result to the Location and add the alert level** (PHR manager, after the result arrives)

```
PUT [base]/Observation/[id]
If-Match: W/"2"
```

Use the version received from the server in `If-Match` when updating. See the [CapabilityStatement](https://dhp.uz/fhir/core/en/CapabilityStatement-DHPCapabilityStatement.html#Observation1-9) for the full list of supported search parameters.

### Related

- [UZ Core Observation](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-observation.html) &middot; [UZ Core Location](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-location.html)
- [Sanitary Laboratory ServiceRequest](StructureDefinition-sanitary-lab-servicerequest.html) &middot; [Sanitary Laboratory Specimen](StructureDefinition-sanitary-lab-specimen.html) &middot; [Sanitary Laboratory DiagnosticReport](StructureDefinition-sanitary-lab-diagnosticreport.html)
- [Sanitary laboratory indicator](ValueSet-sanitary-lab-indicator-vs.html) &middot; [Sanitary research types](ValueSet-sanitary-research-type-vs.html) &middot; [Compliance status to interpretation](ConceptMap-sanitary-lab-compliance-status-to-interpretation.html) &middot; [Sanitary laboratory result number](NamingSystem-sanitary-lab-result-number-system.html)
