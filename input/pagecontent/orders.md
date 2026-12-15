<style>
/* Even, full-width mapping tables (sections vary in column count). */
.col-12 table { table-layout: fixed; width: 100%; }
.col-12 th, .col-12 td { overflow-wrap: anywhere; word-break: break-word; vertical-align: top; }
</style>

This page documents how a state-funded referral and its approval workflow are represented as FHIR resources.

### Overview {#overview}

Orders covers referrals for state-funded treatment and the approval steps that lead from the referring doctor to hospitalization and discharge, following the state health insurance referral procedure (Annex 1 to Resolution of the Cabinet of Ministers No. 694 of 04.11.2025). The data is added to the DHP as individual, atomic FHIR resources. Resources conform to the Orders profiles linked in each section, and to [UZ Core](https://dhp.uz/fhir/core/en/artifacts.html) profiles otherwise.

The referral carries the purpose, the clinical specialty it is addressed to, the diagnosis and the legal grounds under which the treatment is state-funded. Where a standard concept exists it is used directly: SNOMED CT for the referral code and specialty, ICD-10 for the diagnosis and LOINC for the treatment basis parameter and discharge summary sections. The referral purpose, the SBDL criteria and treatment bases, the approval business statuses and their reasons and the funding resolutions are specific to the Uzbek procedure and use local codes with Uzbek, Russian and English designations. Each section below gives the governing profile, a concrete example resource, and a table of the value set and an example code for every field that carries a code.

A typical record links together: the [referral](#making-a-referral) itself, the [benefit](#recording-the-benefit) that supports it, one [approval task](#tracking-approval) per workflow step, and the [discharge summary](#discharge-summary) written when the patient leaves hospital. Every resource names the same [patient](#supporting-resources).

<div>{% include orders-model-en.svg %}</div><br clear="all"/>

### Making a referral (ServiceRequest) {#making-a-referral}

The referral for state-funded diagnostics or treatment. One ServiceRequest carries the referral purpose and specialty in `category`, the ICD-10 diagnosis and the SBDL criterion as separate `reason` repetitions, and the treatment basis as an order detail parameter.

Profile: [OrdersServiceRequest](StructureDefinition-orders-servicerequest.html)

Example: [example-orders-hospitalization-referral](ServiceRequest-example-orders-hospitalization-referral.html)

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| Referral identifier | - | `urn:uuid:90cae480-b963-469d-a2d0-5c5af6b00318` (`system` and `value` both required when present) | `identifier` |
| Status | [ServiceRequestStatusVS](https://dhp.uz/fhir/core/ValueSet-service-request-status-vs.html) | `active` | `status` |
| Intent | [RequestIntentVS](https://dhp.uz/fhir/core/ValueSet-request-intent-vs.html) | `order` | `intent` |
| Service category | [ServiceRequestCategoriesVS](https://dhp.uz/fhir/core/ValueSet-service-request-categories-vs.html) | `SNOMED CT#32485007` (Admission to hospital) | `category[dhpCategory]` |
| Referral purpose | [OrdersServiceRequestReferralPurposeVS](ValueSet-orders-service-request-referral-purpose-vs.html) | `orders-service-request-referral-purpose-cs#purpose-0001-0003` (Treatment) | `category[referralPurpose]` |
| Specialty | [OrdersServiceRequestSpecialtyVS](ValueSet-orders-service-request-specialty-vs.html) | `SNOMED CT#394612005` (Urology) | `category[specialty]` |
| Requested service | [ServiceRequestCodeVS](https://dhp.uz/fhir/core/ValueSet-service-request-code-vs.html), additionally [OrdersServiceRequestCodeVS](ValueSet-orders-service-request-code-vs.html) | `SNOMED CT#310449005` (Referral to hospital) | `code` |
| Priority | [RequestPriorityVS](https://dhp.uz/fhir/core/ValueSet-request-priority-vs.html) | `routine` | `priority` |
| Diagnosis (ICD-10) | [ConditionCodeVS](https://dhp.uz/fhir/core/ValueSet-condition-code-vs.html) | `ICD-10#N20.0` | `reason[icd10]` |
| SBDL criterion | [OrdersSBDLVS](ValueSet-orders-sbdl-vs.html) | `orders-sbdl-cs#SBDL-000001-0` (Solitary kidney stone (uncomplicated course)) | `reason[sbdl]` |
| Treatment basis | [OrdersServiceRequestBasisVS](ValueSet-orders-service-request-basis-vs.html) | `orders-service-request-basis-cs#basis-0001-00001` (Single kidney stone (uncomplicated course)) | `orderDetail.parameter[basis].valueCodeableConcept`, with `code` fixed to `LOINC#86947-9` |
| Payment type | [PaymentTypeVS](https://dhp.uz/fhir/core/ValueSet-payment-type-vs.html) | `payment-type-cs#paytype-0001-0004` (State tariff) | `extension[paymentType]` |
| Funding resolution | [OrdersFundingResolutionVS](ValueSet-orders-funding-resolution-vs.html) | `orders-funding-resolution-cs#paytype-0001-0006` (Resolution No. 5199) | `extension[fundingResolution]` |
| Requested period | - | `2026-03-10` to `2026-03-31` | `occurrencePeriod` |
| Authored on | - | `2026-03-05T13:00:00+05:00` | `authoredOn` |
| Referring clinician | - | reference to [PractitionerRole](#supporting-resources) | `requester` |
| Receiving service | - | reference to [HealthcareService](#supporting-resources) | `performer` |
| Patient | - | reference to [Patient](#supporting-resources) | `subject` |
| Benefit | - | reference to [Observation](#recording-the-benefit) | `supportingInfo` |

The ICD-10 diagnosis and the SBDL criterion are separate `reason` repetitions because UZ Core fixes every coding in `reason[icd10]` to ICD-10, so an SBDL coding cannot sit in that slice. The SBDL criterion and the treatment basis only apply to state-funded treatment for a qualifying diagnosis, so leave them out otherwise.

`extension[paymentType]` keeps the inherited UZ Core payment type. Resolutions 5199 and 311 are additional legal funding grounds and go in the [OrdersFundingResolution](StructureDefinition-orders-funding-resolution.html) extension, so the UZ Core payment type code system is not extended.

The specialty uses SNOMED CT where it has an equivalent concept and a local code from [OrdersServiceRequestSpecialtyCS](CodeSystem-orders-service-request-specialty-cs.html) where SNOMED CT has no equivalent, only a broader, narrower or related concept (for example phthisiatry or hemodialysis). [OrdersServiceRequestSpecialtyToSNOMEDCM](ConceptMap-orders-service-request-specialty-to-snomed-cm.html) maps every local specialty code to SNOMED CT, so the equivalent ones are sent as SNOMED CT.

### Tracking approval steps (Task) {#tracking-approval}

Each step of the approval chain is one Task. Every Task points to the referral it approves through both `basedOn` and `focus`, and to the step that handed the referral on to it through `partOf`. The step is identified by `code`, the outcome of the step by `businessStatus`, and the reason behind a return or refusal by `statusReason`.

Profile: [OrdersReferralApprovalTask](StructureDefinition-orders-referral-approval-task.html)

Example: [example-orders-task-specialist-returned](Task-example-orders-task-specialist-returned.html)

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| Task identifier | - | `system` and `value` both required when present | `identifier` |
| Approval step | [TaskCodesVS](https://dhp.uz/fhir/core/ValueSet-task-codes-vs.html) | `task-codes-cs#approve-specialist` (Approval by specialist) | `code` |
| Referral being approved | - | reference to [OrdersServiceRequest](#making-a-referral) | `basedOn` and `focus` (both required, same referral) |
| Step that handed the referral on | - | reference to [OrdersReferralApprovalTask](#tracking-approval) | `partOf` |
| Status | [TaskStatusVS](https://dhp.uz/fhir/core/ValueSet-task-status-vs.html) | `completed` | `status` |
| Business status | [OrdersTaskBusinessStatusVS](ValueSet-orders-task-business-status-vs.html) | `orders-task-business-status-cs#bstatus-0001-00001` (Returned for revision) | `businessStatus` |
| Status reason | [OrdersTaskStatusReasonVS](ValueSet-orders-task-status-reason-vs.html) | `orders-task-status-reason-cs#reason-0001-00005` (Additional examinations are required) | `statusReason` |
| Comment | - | `Buyrak va siydik yo'llarining UTT natijasi biriktirilmagan` | `note.text` |
| Intent | [TaskIntentVS](https://dhp.uz/fhir/core/ValueSet-task-intent-vs.html) | `order` | `intent` |
| Patient | - | reference to [Patient](#supporting-resources) | `for` |
| Responsible organization | - | reference to [Organization](#supporting-resources) (or PractitionerRole) | `owner` |
| Clinician who performed the step | - | reference to [PractitionerRole](#supporting-resources) | `performer.actor` |
| Requesting organization | - | reference to [Organization](#supporting-resources) | `requester` |
| Organization asked to perform the step | - | reference to [Organization](#supporting-resources) | `requestedPerformer` |
| Deadline | - | `2026-03-05T14:00:00+05:00` to `2026-03-07T18:00:00+05:00` | `requestedPeriod` |
| Actual execution | - | `2026-03-06T10:15:00+05:00` to `2026-03-06T11:00:00+05:00` | `executionPeriod` |
| Created | - | `2026-03-05T14:00:00+05:00` | `authoredOn` |

The profile derives from FHIR Task rather than the UZ Core referral approval Task because UZ Core binds `businessStatus` to a required value set without the Orders steps. It keeps the UZ Core task codes, status, intent and reference restrictions, and binds `businessStatus` to the UZ Core business statuses plus the Orders codes. When a Task is still open after its `requestedPeriod.end`, set `businessStatus` to `task-business-status-cs#overdue` (Overdue); the profile warns when this is missing.

#### Approval steps {#approval-steps}

The examples follow one referral through every step. Each step is completed with the business status that hands it on to the next:

| Step | `code` | `businessStatus` when the step ends | Example |
| :--- | :--- | :--- | :--- |
| Family doctor approves | `approve-family-doctor` | `task-business-status-cs#confirmed` (Confirmed) | [example-orders-task-family-doctor](Task-example-orders-task-family-doctor.html) |
| Specialist returns the referral | `approve-specialist` | `bstatus-0001-00001` (Returned for revision), with `statusReason` | [example-orders-task-specialist-returned](Task-example-orders-task-specialist-returned.html) |
| Specialist approves the revised referral | `approve-specialist` | `bstatus-0001-00002` (Request sent to the regional commission) | [example-orders-task-specialist](Task-example-orders-task-specialist.html) |
| Regional commission approves | `approve-regional-commission` | `bstatus-0001-00003` (Request sent to the republican commission) | [example-orders-task-regional-commission](Task-example-orders-task-regional-commission.html) |
| National commission approves | `approve-national-commission` | `bstatus-0001-00004` (Awaiting selection of a medical institution) | [example-orders-task-national-commission](Task-example-orders-task-national-commission.html) |
| Receiving clinic admits and discharges | `approve-hospitalization` | `bstatus-0001-00005` to `bstatus-0001-00007` while in progress, then `bstatus-0001-00009` (Discharged) or `bstatus-0001-00008` (Refusal of treatment) | [example-orders-task-hospitalization](Task-example-orders-task-hospitalization.html) |

Status reasons `reason-0001-00001` to `reason-0001-00006` explain why a referral is returned for revision; `reason-0001-00007` to `reason-0001-00011` record why the patient refuses or cannot take up the treatment.

### Recording the benefit (Observation) {#recording-the-benefit}

A benefit that entitles the patient to state-funded treatment is recorded as a UZ Core socioeconomic Observation and referenced from the referral's `supportingInfo`.

Profile: [UZCoreSocioeconomicObservation](https://dhp.uz/fhir/core/StructureDefinition-uz-core-socioeconomic-observation.html)

Example: [example-orders-nodira-benefits](Observation-example-orders-nodira-benefits.html)

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| Observation code | [SocioeconomicObservationCodesVS](https://dhp.uz/fhir/core/ValueSet-socioeconomic-observation-codes-vs.html) | `SNOMED CT#1303306008` (Eligible for benefit) | `code` |
| Benefit | [BenefitsVS](https://dhp.uz/fhir/core/ValueSet-benefits-vs.html) | `benefits-cs#regis0004.00009` (Persons from low-income families established through the Unified register of Social Protection) | `valueCodeableConcept` |
| Recorded on | - | `2026-03-05` | `effectiveDateTime` |
| Patient | - | reference to [Patient](#supporting-resources) | `subject` |

### Writing the discharge summary (Composition) {#discharge-summary}

When the patient is discharged, the receiving clinic writes a discharge summary (epicrisis) as a UZ Core Composition. Its sections use LOINC codes where LOINC has an equivalent and local codes otherwise.

Profile: [UZCoreComposition](https://dhp.uz/fhir/core/StructureDefinition-uz-core-composition.html)

Example: [example-orders-discharge-summary](Composition-example-orders-discharge-summary.html)

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| Document type | [CompositionTypeVS](https://dhp.uz/fhir/core/ValueSet-composition-type-vs.html) | `composition-type-cs#emdoc-0010-0106` (Extract from patient medical record) and `LOINC#18842-5` (Discharge summary) | `type` |
| Status | [CompositionStatusVS](https://dhp.uz/fhir/core/ValueSet-composition-status-vs.html) | `final` | `status` |
| Title | - | `Chiqish epikrizi` | `title` |
| Date | - | `2026-03-24T12:00:00+05:00` | `date` |
| Author | - | reference to [PractitionerRole](#supporting-resources) | `author` |
| Patient | - | reference to [Patient](#supporting-resources) | `subject` |
| Section | [OrdersDischargeSummarySectionVS](ValueSet-orders-discharge-summary-section-vs.html) | `LOINC#10154-3` (Chief complaint Narrative - Reported), `orders-discharge-summary-section-cs#epicris-0001-00002` (Life history (Anamnesis vitae)) | `section.code` |
| Section text | - | narrative | `section.text` |

UZ Core gives `section.code` only an example binding, so OrdersDischargeSummarySectionVS lists the expected sections without being enforced.

### Supporting resources {#supporting-resources}

These resources are referenced by the records above.

| Resource | Referenced as | Example | Role |
| :--- | :--- | :--- | :--- |
| Patient | [UZCorePatient](https://dhp.uz/fhir/core/StructureDefinition-uz-core-patient.html) | [example-orders-patient](Patient-example-orders-patient.html) | The person referred for treatment (`subject`, `for`) |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/StructureDefinition-uz-core-organization.html) | [example-orders-clinic](Organization-example-orders-clinic.html) | The referring clinic (`requester` on each Task, `owner` of the family doctor step) |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/StructureDefinition-uz-core-organization.html) | [example-orders-hospital](Organization-example-orders-hospital.html) | The receiving hospital (`owner` and `requestedPerformer` of the specialist and hospitalization steps) |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/StructureDefinition-uz-core-organization.html) | [example-orders-regional-commission](Organization-example-orders-regional-commission.html) | The regional commission (`owner` and `requestedPerformer` of its step) |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/StructureDefinition-uz-core-organization.html) | [example-orders-national-commission](Organization-example-orders-national-commission.html) | The national (republican) commission (`owner` and `requestedPerformer` of its step) |
| HealthcareService | [UZCoreHealthcareService](https://dhp.uz/fhir/core/StructureDefinition-uz-core-healthcareservice.html) | [example-orders-urology-service](HealthcareService-example-orders-urology-service.html) | The service the referral is addressed to (`performer`) |
| PractitionerRole | [UZCorePractitionerRole](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner-role.html) | [example-orders-family-doctor-role](PractitionerRole-example-orders-family-doctor-role.html) | The referring family doctor (`requester` on the referral) |
| PractitionerRole | [UZCorePractitionerRole](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner-role.html) | [example-orders-specialist-role](PractitionerRole-example-orders-specialist-role.html) | The urologist at the receiving hospital (`performer.actor`, `author`) |
| Practitioner | [UZCorePractitioner](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner.html) | [example-orders-practitioner](Practitioner-example-orders-practitioner.html) | The family doctor (`practitioner` of the family doctor role) |
| Practitioner | [UZCorePractitioner](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner.html) | [example-orders-urologist](Practitioner-example-orders-urologist.html) | The urologist (`practitioner` of the specialist role) |
