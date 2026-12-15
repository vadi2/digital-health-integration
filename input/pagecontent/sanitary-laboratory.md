This page describes how the laboratory information system of the sanitary-epidemiological service (LIS SES) sends sanitary laboratory testing to DHP: the samples of water, air, soil and food that SES staff take at a sampling object, the indicators measured in each sample, and the report that the sanitary doctor confirms.

### Overview {#overview}

Sanitary laboratory testing is about a place, not a person. Every resource names the sampling object, a [UZ Core Location](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-location.html) such as a consumer tap of the water supply network, as its `subject`; there is no Patient. The organization responsible for the object is the Location's `managingOrganization`. The LIS SES sends only the object address, in `subject.display`; the PHR manager then finds or creates the Location and its organization and adds the reference to the result and the sample. This guide adds four profiles, one for each step. The paper forms behind these steps are described in [11.0 Sanitary-Epidemiology](forms-volume-11-sanitary-epidemiology.html).

| Step | Resource | Profile |
| :--- | :--- | :--- |
| [Draw up the sampling act](#sampling-act) | ServiceRequest | [Sanitary Laboratory ServiceRequest](StructureDefinition-sanitary-lab-servicerequest.html) |
| [Take and receive the samples](#samples) | Specimen | [Sanitary Laboratory Specimen](StructureDefinition-sanitary-lab-specimen.html) |
| [Record the sample result](#results) | Observation | [Sanitary Laboratory Result Observation](StructureDefinition-sanitary-lab-result-observation.html) |
| [Confirm the report](#report) | DiagnosticReport | [Sanitary Laboratory DiagnosticReport](StructureDefinition-sanitary-lab-diagnosticreport.html) |
| [Reject a sample](#rejection) | ServiceRequest, Specimen | [Sanitary Laboratory ServiceRequest](StructureDefinition-sanitary-lab-servicerequest.html), [Sanitary Laboratory Specimen](StructureDefinition-sanitary-lab-specimen.html) |

The people involved are [UZ Core PractitionerRoles](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-practitioner-role.html): the sanitary doctor assistant who takes the samples, the laboratory technician who measures the indicators, and the sanitary doctor who confirms the results. The SES laboratory is a [UZ Core Organization](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-organization.html).

```mermaid
graph LR
    SR["ServiceRequest<br/>sampling act"]
    SP["Specimen<br/>sample"]
    OBS["Observation<br/>sample result,<br/>indicators in component"]
    DR["DiagnosticReport<br/>report"]
    LOC["Location<br/>sampling object"]

    SR -->|specimen| SP
    SP -->|request| SR
    OBS -->|basedOn| SR
    OBS -->|specimen| SP
    DR -->|basedOn| SR
    DR -->|specimen| SP
    DR -->|result| OBS
    SR -->|subject| LOC
    SP -->|subject| LOC
    OBS -->|subject| LOC
    DR -->|subject| LOC
```

### Drawing up the sampling act {#sampling-act}

The SES employee who takes the samples draws up a sampling act, a [Sanitary Laboratory ServiceRequest](StructureDefinition-sanitary-lab-servicerequest.html) addressed to the SES laboratory. It is `active` while the samples are in the laboratory and becomes `completed` once the sanitary doctor confirms the report.

| Information to record | Value set or system | Example | Stored in |
| :--- | :--- | :--- | :--- |
| Act number | [NamingSystem](NamingSystem-sanitary-sampling-act-number-system.html) | system `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act`, value `SA-2026-000247` | `identifier` |
| Laboratory procedure | SNOMED CT | `108252007` | `category[dhpCategory]` |
| Inspection type | [Sanitary inspection types](ValueSet-sanitary-inspection-type-vs.html) | `sanitary-inspection-type-cs#sanins-0001-00001` (water testing) | `category[inspectionType]` |
| Act template | [Sanitary sampling act templates](ValueSet-sanitary-sampling-act-template-vs.html) | `sanitary-sampling-act-template-cs#sanact-0001-00001` (water sampling act) | `code` |
| Laboratory department | [Sanitary laboratory departments](ValueSet-sanitary-lab-department-vs.html) | `sanitary-lab-department-cs#sanlab-0001-00001` (sanitary and hygiene laboratory) | `performerType` |
| Payment type | UZ Core payment type | `payment-type-cs#paytype-0001-0001` (free) | `extension[paymentType]` |
| When the samples were taken | - | `2026-12-01T09:30:00+05:00` | `occurrenceDateTime` |
| Who took them | - | sanitary doctor assistant | `requester` |
| Laboratory and technician | - | SES laboratory, then the technician assigned on receipt | `performer` |
| Reason and basis | text | "Ichimlik suvi sifatini rejali monitoring qilish" | `reason`, `supportingInfo` |

Example: [drinking water sampling act](ServiceRequest-example-sanitary-lab-servicerequest.html).

### Taking and receiving the samples {#samples}

Each sample is a [Sanitary Laboratory Specimen](StructureDefinition-sanitary-lab-specimen.html) listed in the act's `specimen` and pointing back to it in `request`. The sample number is the QR code on the container, under the [sanitary sample number](NamingSystem-sanitary-sample-number-system.html) system. The sample name in `type` comes from [Substance names](ValueSet-substance-names-vs.html): a SNOMED CT substance where one fits, otherwise a national [Substance name](CodeSystem-substance-names-cs.html) code, with the LIS SES name in `type.text`. When the laboratory receives the sample, it adds its registration number in `accessionIdentifier`, under the [sanitary laboratory accession number](NamingSystem-sanitary-lab-accession-number-system.html) system, and the time in `receivedTime`.

Example: [drinking water sample](Specimen-example-sanitary-lab-specimen.html).

### Recording the sample result {#results}

The result of one sample is a [Sanitary Laboratory Result Observation](StructureDefinition-sanitary-lab-result-observation.html), and each indicator measured in the sample is one of its `component`s. The indicator in `component.code` comes from the [Sanitary laboratory indicator](CodeSystem-sanitary-lab-indicator-cs.html) code system, with 3,027 LIS SES indicators in Uzbek, Russian and English. A second category gives the research type from [Sanitary research types](ValueSet-sanitary-research-type-vs.html): food, air, soil or water. The indicator result is a Quantity, or a string for organoleptic results such as smell or colour; when it is missing or invalid, `component.dataAbsentReason` is `not-performed`. The norm goes in `component.referenceRange`, with the standard from the LIS SES norm ("Standartlar") in `component.referenceRange.text`: a component has no `method` in FHIR R5.

The LIS SES compliance status of each indicator is sent as `component.interpretation`, mapped with the [compliance status ConceptMap](ConceptMap-sanitary-lab-compliance-status-to-interpretation.html): `COMPLIANT` → `N`, `BELOW` → `L`, `ABOVE` → `H`, `NON_COMPLIANT` → `A`, `UNCERTAIN` → `IND`, and no interpretation for `UNKNOWN` or `NOT_APPLICABLE`.

Example: [drinking water result](Observation-example-sanitary-lab-result-drinking-water.html) with residual chlorine below the norm and nitrates within it.

### Confirming the report {#report}

The report of one sample is a [Sanitary Laboratory DiagnosticReport](StructureDefinition-sanitary-lab-diagnosticreport.html) that lists the sample result in `result` and carries the sanitary doctor's `conclusion`. The doctor is the `resultsInterpreter`, and `issued` is when they confirmed it. The report type in `code` comes from [Sanitary laboratory report types](ValueSet-sanitary-lab-report-type-vs.html): UZ Core report types for water, soil and food, and the [Sanitary laboratory report type](CodeSystem-sanitary-lab-report-type-cs.html) code system for air. Send the report, its results and the sampling act set to `completed` together in a transaction Bundle. A report the sanitary doctor has confirmed is not corrected in the LIS SES.

Example: [drinking water report](DiagnosticReport-example-sanitary-lab-diagnosticreport.html).

### Rejecting a sample {#rejection}

When the laboratory rejects the samples on receipt, for example because a sample arrived in a non-sterile container, the sampling act is set to `revoked` with the reason in `note`, and each sample is set to `unavailable`. No results or report are sent. When the head of department or the sanitary doctor rejects a result, it goes back to the laboratory technician inside the LIS SES and nothing changes in DHP.

Examples: [rejected sampling act](ServiceRequest-example-sanitary-lab-servicerequest-revoked.html), [rejected sample](Specimen-example-sanitary-lab-specimen-rejected.html).

### Identifiers {#identifiers}

| Number | NamingSystem | Stored in |
| :--- | :--- | :--- |
| Sampling act number | [sanitary-sampling-act](NamingSystem-sanitary-sampling-act-number-system.html) | `ServiceRequest.identifier` |
| Sample number (QR code) | [sanitary-sample](NamingSystem-sanitary-sample-number-system.html) | `Specimen.identifier` |
| Laboratory registration number | [sanitary-lab-accession](NamingSystem-sanitary-lab-accession-number-system.html) | `Specimen.accessionIdentifier` |
| Result ID | [sanitary-lab-result](NamingSystem-sanitary-lab-result-number-system.html) | `Observation.identifier` |
| Report number | [sanitary-lab-report](NamingSystem-sanitary-lab-report-number-system.html) | `DiagnosticReport.identifier` |
