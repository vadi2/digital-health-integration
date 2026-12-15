<style>
/* Even, full-width mapping tables (sections vary in column count). */
.col-12 table { table-layout: fixed; width: 100%; }
.col-12 th, .col-12 td { overflow-wrap: anywhere; word-break: break-word; vertical-align: top; }
</style>

This page documents how DMED electronic prescriptions, their dispensing and medicine administration are represented as FHIR resources.

### Overview {#overview}

Prescription covers ordinary and reimbursement prescriptions written in DMED, the approval of reimbursement prescriptions by a reviewer, dispensing by a pharmacy and the administration of medicines by healthcare personnel during a treatment course. Reimbursement prescriptions are covered by the State Health Insurance Fund programme, which sets the eligible diagnoses, medicines, quantity and duration limits. DMED runs the workflow and sends each resource to the DHP once it is signed; the data is added as individual, atomic FHIR resources. Resources conform to the Prescription profiles linked in each section, and to [UZ Core](https://dhp.uz/fhir/core/en/artifacts.html) profiles otherwise.

Where a standard concept exists it is used directly: the UZ Core INN code system, otherwise WHO ATC, for the medicine, SNOMED CT for routes and cancellation reasons, ICD-10 for the diagnosis and UCUM for durations. DMED keeps its own codes for prescription types, statuses, routes, dose forms, INN, intake timing, frequency periods and cancellation reasons; DMED sends them as they are and the [ConceptMaps](#terminology) translate them to the standard codes. Prescription-specific errors use local codes with Uzbek, Russian and English designations. Each section below gives the governing profile, a concrete example resource, and a table of the value set and an example code for every field that carries a code.

A typical record links together: the [prescription](#writing-a-prescription) and the [medicine](#choosing-the-medicine) it orders, the [signature](#signing-the-prescription) of the prescription, one [dispense](#dispensing-the-medicine) per pharmacy handover with its [sale amount](#recording-the-sale-amount), and, independently of prescriptions, the [administrations](#administering-the-medicine) of a treatment course. Every resource names the same [patient](#supporting-resources).

<div>{% include prescription-model-en.svg %}</div><br clear="all"/>

### Writing a prescription (MedicationRequest) {#writing-a-prescription}

One MedicationRequest is one prescribed medicine. DMED sends it once the doctor has signed it; an unsigned prescription is not sent, so `draft` is not used. An ordinary prescription (number prefix `A`) is available to pharmacies after signing; a reimbursement prescription (prefix `R`) stays hidden from pharmacies until a reviewer approves it.

Profile: [PrescriptionMedicationRequest](StructureDefinition-prescription-medicationrequest.html)

Example: [example-ordinary-prescription](MedicationRequest-example-ordinary-prescription.html), [example-reimbursement-prescription](MedicationRequest-example-reimbursement-prescription.html)

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| Prescription number | - | `A00012076` (required) | `identifier[dmedPrescription]` |
| Prescription UUID | - | `8fe0325e-79bb-4f0c-9e8a-3f47523578d1` | `identifier[dmedPrescriptionUUID]` |
| Status | [MedicationRequestStatusVS](https://dhp.uz/fhir/core/ValueSet-medicationrequest-status-vs.html) | `active` | `status` |
| Status reason | [MedicationRequestStatusReasonVS](https://dhp.uz/fhir/core/ValueSet-medicationrequest-status-reason-vs.html) | `SNOMED CT#438833006` (Administration of medication contraindicated), from [example-prescription-cancelled](MedicationRequest-example-prescription-cancelled.html) | `statusReason` |
| Status changed | - | `2026-09-18T09:10:00+05:00` | `statusChanged` |
| Intent | [MedicationRequestIntentVS](https://dhp.uz/fhir/core/ValueSet-medicationrequest-intent-vs.html) | `order` (fixed) | `intent` |
| Care setting | [MedicationRequestAdminLocationVS](https://dhp.uz/fhir/core/ValueSet-medicationrequest-admin-location-vs.html) | `medicationrequest-admin-location#outpatient` (Outpatient) (required) | `category` |
| Reimbursement | - | `medication-request-order-type-cs#rembr-0001-00001` (Reimburseable Order), from [example-reimbursement-prescription](MedicationRequest-example-reimbursement-prescription.html) | `category` |
| Medicine | - | reference to [Medication](#choosing-the-medicine) | `medication.reference` |
| Patient | - | reference to [Patient](#supporting-resources) | `subject` |
| Appointment | - | reference to [Encounter](#supporting-resources) | `encounter` |
| Written on | - | `2026-09-17T09:00:00+05:00` | `authoredOn` |
| Prescriber | - | reference to [PractitionerRole](#supporting-resources) | `requester` |
| Diagnosis | [ConditionCodeVS](https://dhp.uz/fhir/core/ValueSet-condition-code-vs.html) | `ICD-10#M17.9` (Gonarthrosis, unspecified) and a reference to [Condition](#supporting-resources) | `reason` |
| Person who collects the medicine | - | reference to RelatedPerson or PractitionerRole | `extension[trustee]` |
| Course dates | - | `2026-09-17` to `2026-10-16` | `effectiveDosePeriod` |
| Doses per period | - | `3` per `1` | `dosageInstruction.timing.repeat.frequency`, `period` |
| Frequency period | [UnitsOfTime](https://hl7.org/fhir/R5/valueset-units-of-time.html) | `d` | `dosageInstruction.timing.repeat.periodUnit` |
| Course length | - | `30` `d` (UCUM) | `dosageInstruction.timing.repeat.boundsDuration` |
| Intake timing | [EventTimingVS](https://dhp.uz/fhir/core/ValueSet-event-timing-vs.html) | - | `dosageInstruction.timing.repeat.when` |
| Route | [RouteCodeVS](https://dhp.uz/fhir/core/ValueSet-route-code-vs.html) | `SNOMED CT#26643006` (Oral route) | `dosageInstruction.route` |
| Method | [DMEDPrescriptionRouteVS](ValueSet-dmed-prescription-route-vs.html) | - | `dosageInstruction.method` |
| Dose | [MedicationTotalVolumeUnitsVS](https://dhp.uz/fhir/core/ValueSet-medication-total-volume-units-vs.html) | `1` `medication-total-volume-local-units-cs#piece` (piece) | `dosageInstruction.doseAndRate.doseQuantity` |
| Instructions for the patient | - | `Take one tablet three times a day for 30 days.` | `dosageInstruction.patientInstruction` |
| Total quantity | [MedicationTotalVolumeUnitsVS](https://dhp.uz/fhir/core/ValueSet-medication-total-volume-units-vs.html) | `90` `piece` | `dispenseRequest.quantity` |
| Supply duration | - | `30` `d` (UCUM, at most 90 days) | `dispenseRequest.expectedSupplyDuration` |
| Validity | - | `2026-09-17` to `2026-12-15` | `dispenseRequest.validityPeriod` |
| Reimbursement decision | - | reference to the ClaimResponse | `insurance` |

A reimbursement prescription must have a `reason`. The supply duration of any prescription is at most 90 days, and the course length (`boundsDuration`) and course dates (`effectiveDosePeriod`) are kept apart from the validity of the prescription (`dispenseRequest.validityPeriod`). Dose and quantities use the UZ Core piece unit; pack codes are not quantities.

The route comes from the [DMED route](ConceptMap-dmed-prescription-route-to-fhir-route.html) ConceptMap. Five DMED routes name a method rather than a route, such as Инстилляция or Капельно; for them `route` is left out and the DMED code goes to `method`. Each dosage instruction has either a route or a method. The intake timing comes from the [DMED intake timing](ConceptMap-dmed-prescription-receive-mode-to-event-timing.html) ConceptMap and is left out when the patient may take the medicine at any time.

The trustee extension is the UZ Core [trustee](https://dhp.uz/fhir/core/StructureDefinition-trustee.html). A relative is a UZ Core RelatedPerson; a patronage nurse is a UZ Core PractitionerRole. The safe code that DMED gives the patient is never sent to the DHP.

Renewing a prescription creates a new one with a new number. DMED keeps no link to the earlier prescription, so `priorPrescription` and `basedOn` are left out, as in [example-prescription-renewed](MedicationRequest-example-prescription-renewed.html).

The Prescription integration is the only writer of MedicationRequest. The Reimbursement integration creates the Claim for a reimbursement prescription after it is signed and records its decision in a ClaimResponse; Prescription then adds the ClaimResponse to `insurance`. The prescription's `validityPeriod` stays the DMED validity, while the funding window is `ClaimResponse.preAuthPeriod`, and a funding refusal does not change the prescription's status.

#### Prescription statuses {#prescription-statuses}

DMED keeps prescription, approval and dispensing states in one status. The [DMED prescription status](ConceptMap-dmed-prescription-status-to-medication-request-status.html) ConceptMap gives the MedicationRequest status for each:

| DMED status | `status` | Example |
| :--- | :--- | :--- |
| Not signed | not sent | - |
| Not issued | `active` | [example-ordinary-prescription](MedicationRequest-example-ordinary-prescription.html) |
| Awaiting confirmation | `active` | [example-reimbursement-prescription](MedicationRequest-example-reimbursement-prescription.html) |
| Revision requested | `on-hold`, with the reviewer's comment in `statusReason.text` | [example-prescription-on-hold](MedicationRequest-example-prescription-on-hold.html) |
| Approved | `active` | - |
| Partially issued | `active` | - |
| Issued | `completed` | - |
| Expired | `ended` | - |
| Cancelled | `cancelled`, with the reason in `statusReason`; `ended` when DMED cancelled it because it expired | [example-prescription-cancelled](MedicationRequest-example-prescription-cancelled.html) |

The [DMED cancellation reason](ConceptMap-dmed-prescription-cancellation-reason-to-status-reason.html) ConceptMap gives the SNOMED CT reason; a pharmacist who rejects a prescription gives the reason only as text. A later edit of a signed prescription keeps the same number and is a new version of the same resource.

### Choosing the medicine (Medication) {#choosing-the-medicine}

The medicine of a prescription is a Pharmaceutical Committee registry product chosen in DMED. A dispense references a separate Medication of the batch handed over, shared by all dispenses of that batch, and an administration references the ward stock item it was taken from.

Profile: [PrescriptionMedication](StructureDefinition-prescription-medication.html)

Example: [example-prescription-medication](Medication-example-prescription-medication.html)

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| DMED trade name | - | `48210` | `identifier[dmedMedication]` |
| Registry box group | - | `102345` | `identifier[uzpharmBoxGroupID]` |
| GTIN | - | `09506000134352`, from [example-prescription-medication-batch](Medication-example-prescription-medication-batch.html) | `identifier[globalTradeItemID]` |
| Ward stock item | - | `222`, from [example-prescription-course-medication](Medication-example-prescription-course-medication.html) | `identifier` with system `https://dhp.uz/fhir/core/sid/prd/uz/dmed-treatment-item` |
| Medicine | [MedicationClassificationVS](https://dhp.uz/fhir/core/ValueSet-medication-classification-vs.html) | `inn-medication-name-cs#005325` (paracetamol) (required) | `code` |
| Status | [MedicationStatusVS](https://dhp.uz/fhir/core/ValueSet-medication-status-vs.html) | `active` (required) | `status` |
| Dose form | [MedicationDoseFormVS](https://dhp.uz/fhir/core/ValueSet-medication-doseform-vs.html) | `medication-doseform-cs#TAB101` (tablets) (required) | `doseForm` |
| Batch number | - | `PCM-0926`, from [example-prescription-medication-batch](Medication-example-prescription-medication-batch.html) | `batch.lotNumber` |
| Expiry date | - | `2028-08-31` | `batch.expirationDate` |

`code` is the UZ Core INN code, or the WHO ATC code when UZ Core has no INN for the medicine, as the [DMED INN](ConceptMap-dmed-prescription-inn-to-medication-classification-cm.html) ConceptMap gives it. A combination product gets its ATC code in `code`, and each component its own INN in `ingredient.item`. The dose form comes from the [DMED dose form](ConceptMap-dmed-prescription-dose-form-to-medication-doseform-cm.html) ConceptMap.

### Signing the prescription (Provenance) {#signing-the-prescription}

A Provenance records the doctor's signature of a prescription version. It is sent with the prescription when the prescription is signed, and again when it is signed after an edit; status changes and approvals are recorded in AuditEvent.

Profile: [PrescriptionProvenance](StructureDefinition-prescription-provenance.html)

Example: [example-prescription-signature](Provenance-example-prescription-signature.html)

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| Signed prescription | - | reference to [MedicationRequest](#writing-a-prescription) | `target` |
| Activity | [ProvenanceActivityTypesVS](https://dhp.uz/fhir/core/ValueSet-provenance-activity-types-vs.html) | `v3-DocumentCompletion#LA` (legally authenticated) | `activity` |
| Signed at | - | `2026-09-17T09:01:00+05:00` | `occurredDateTime` |
| Recorded | - | `2026-09-17T09:01:05+05:00` | `recorded` |
| Patient | - | reference to [Patient](#supporting-resources) | `patient` |
| Signing doctor | - | `provenance-participant-type#author` (Author) and a reference to [PractitionerRole](#supporting-resources) | `agent.type`, `agent.who` |
| Signature | - | `urn:iso-astm:E1762-95:2013#1.2.840.10065.1.12.1.1` (Author's Signature), `application/jose` | `signature` |

The profile derives from base Provenance rather than UZ Core Provenance, because UZ Core Provenance does not yet allow a MedicationRequest as `target`. It keeps the UZ Core activity binding. A signature belongs to one prescription version; a later edit is signed again with a new Provenance.

### Dispensing the medicine (MedicationDispense) {#dispensing-the-medicine}

Each handover by the pharmacy is one MedicationDispense. An ordinary prescription may be dispensed in parts and rounded up to whole packs; a reimbursement prescription is dispensed in full, in whole packs.

Profile: [PrescriptionMedicationDispense](StructureDefinition-prescription-medicationdispense.html)

Example: [example-prescription-dispense](MedicationDispense-example-prescription-dispense.html)

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| Dispense identifier | - | `DISP-A00012076-01` (required) | `identifier[dmedDispense]` |
| Package marking codes | - | `010950600013435221DEMO-PACK-001` | `identifier[markingID]` |
| Status | [MedicationDispenseStatusVS](https://dhp.uz/fhir/core/ValueSet-medicationdispense-status-vs.html) | `completed` | `status` |
| Reason not dispensed | [MedicationDispenseStatusReasonVS](https://dhp.uz/fhir/core/ValueSet-medicationdispense-status-reason-vs.html) | `medicationdispense-status-reason#frr04` (Product unavailable), from [example-prescription-dispense-declined](MedicationDispense-example-prescription-dispense-declined.html) | `notPerformedReason` |
| Care setting | [MedicationDispenseAdminLocationVS](https://dhp.uz/fhir/core/ValueSet-medicationdispense-admin-location-vs.html) | `medicationdispense-admin-location#outpatient` (Outpatient) | `category` |
| Medicine handed over | - | reference to the batch [Medication](#choosing-the-medicine) | `medication.reference` |
| Patient | - | reference to [Patient](#supporting-resources) | `subject` |
| Pharmacist | - | reference to [PractitionerRole](#supporting-resources) | `performer.actor` |
| Prescription | - | reference to [MedicationRequest](#writing-a-prescription) (required) | `authorizingPrescription` |
| Quantity | [MedicationTotalVolumeUnitsVS](https://dhp.uz/fhir/core/ValueSet-medication-total-volume-units-vs.html) | `80` `piece` | `quantity` |
| Recorded | - | `2026-09-18T10:40:00+05:00` | `recorded` |
| Handed over | - | `2026-09-18T10:40:00+05:00` | `whenHandedOver` |
| Received by | - | reference to [Patient](#supporting-resources), or the trustee | `receiver` |

A completed dispense has a quantity, handover time and receiver; a declined one has a reason and no handover. Only the dispense identifier identifies the event: the package codes and batch number must not be used to update or deduplicate dispenses. Package codes may be incomplete for dispenses made in the DMED web interface, so a dispense is not rejected for missing codes and the quantity is not derived from them. A dispense recorded by mistake is set to `entered-in-error` together with its ChargeItem, and its history is kept.

### Recording the sale amount (ChargeItem) {#recording-the-sale-amount}

The full sale amount of a dispense is a UZ Core ChargeItem with the same identifier. It is separate from the reimbursement benefit, which the Reimbursement integration records in ClaimResponse.

Profile: [UZCoreChargeItem](https://dhp.uz/fhir/core/StructureDefinition-uz-core-chargeitem.html)

Example: [example-prescription-dispense-charge](ChargeItem-example-prescription-dispense-charge.html)

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| Dispense identifier | - | `DISP-A00012076-01` | `identifier` |
| Status | [ChargeItemStatusVS](https://dhp.uz/fhir/core/ValueSet-chargeitem-status-vs.html) | `billable` | `status` |
| Charge | - | `SNOMED CT#373784005` (Dispensing medication) | `code` |
| Patient | - | reference to [Patient](#supporting-resources) | `subject` |
| Dispense | - | reference to [MedicationDispense](#dispensing-the-medicine) | `service` |
| Sale amount | - | `base`, `32000` UZS | `totalPriceComponent` |

### Administering the medicine (MedicationAdministration) {#administering-the-medicine}

A MedicationAdministration records a dose that a nurse or another member of the staff gave during a DMED treatment course, at a clinic or in hospital. It does not depend on electronic prescriptions, so `request` is not used. Self-administration at home is not recorded.

Profile: [PrescriptionMedicationAdministration](StructureDefinition-prescription-medicationadministration.html)

Example: [example-prescription-administration](MedicationAdministration-example-prescription-administration.html)

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| Administration identifier | - | `ADM-30814-01` (required) | `identifier[dmedAdministration]` |
| Treatment course | - | `30814` (required) | `identifier[treatmentCourse]` |
| Course item | - | `30814-1` (required) | `identifier[treatmentCourseOrder]` |
| Status | [MedicationAdministrationStatusVS](https://dhp.uz/fhir/core/ValueSet-medicationadministration-status-vs.html) | `completed` | `status` |
| Reason not given | [MedicationAdministrationStatusReasonVS](https://dhp.uz/fhir/core/ValueSet-medicationadministration-status-reason-vs.html) | text `Пациент отказался от процедуры`, from [example-prescription-administration-not-done](MedicationAdministration-example-prescription-administration-not-done.html) | `statusReason` |
| Medicine | [MedicationClassificationVS](https://dhp.uz/fhir/core/ValueSet-medication-classification-vs.html) | `inn-medication-name-cs#005325` (paracetamol) and a reference to [Medication](#choosing-the-medicine) | `medication` |
| Treatment course | - | reference to [CarePlan](#supporting-resources) | `basedOn` |
| Patient | - | reference to [Patient](#supporting-resources) | `subject` |
| Appointment | - | reference to [Encounter](#supporting-resources) | `encounter` |
| Given at | - | `2026-09-18T08:00:00+05:00` (required) | `occurenceDateTime` |
| Recorded | - | `2026-09-18T08:01:00+05:00` | `recorded` |
| Nurse | - | reference to [PractitionerRole](#supporting-resources) | `performer.actor` |
| Route | [RouteCodeVS](https://dhp.uz/fhir/core/ValueSet-route-code-vs.html) | `SNOMED CT#26643006` (Oral route) | `dosage.route` |
| Method | [DMEDAdministrationMethodVS](ValueSet-dmed-administration-method-vs.html) | - | `dosage.method` |
| Dose | [MedicationTotalVolumeUnitsVS](https://dhp.uz/fhir/core/ValueSet-medication-total-volume-units-vs.html) | `1` `piece` | `dosage.dose` |

`basedOn` and `encounter` are filled when the DHP has the CarePlan of the course and the appointment Encounter, which is the case for courses started at an outpatient appointment; the course identifiers are always sent. `dosage.method` carries the DMED administration method code, and `dosage.route` the route that the [DMED administration method](ConceptMap-dmed-administration-method-to-fhir-route.html) ConceptMap gives for it; the two methods without a route send only `dosage.method`. `occurenceDateTime` is the R5 spelling of the element.

### Sending the data (Bundle) {#sending-the-data}

A prescription is sent as a transaction Bundle with its Medication and Provenance, and a dispense with its batch Medication and ChargeItem, so that each is stored atomically. Each entry uses conditional create on its identifier, so a repeated delivery does not create duplicates; updates are version-aware.

Example: [example-prescription-transaction](Bundle-example-prescription-transaction.html), [example-prescription-dispense-transaction](Bundle-example-prescription-dispense-transaction.html)

A successful transaction returns a transaction-response Bundle, as in [example-prescription-transaction-response](Bundle-example-prescription-transaction-response.html). A failed one returns an OperationOutcome, as in [example-prescription-operation-outcome](OperationOutcome-example-prescription-operation-outcome.html), whose `issue.details` carries a code from [PrescriptionErrorVS](ValueSet-prescription-error-vs.html), `issue.code` a FHIR issue type, and `issue.expression` the FHIRPath of the field in error. A DMED code that has no mapping yet is rejected with `terminology-crosswalk-not-found`; its display text is never used instead of a code.

### Terminology {#terminology}

These ConceptMaps translate the DMED codes. Only mappings without doubt are published; a code without one is rejected until it is reviewed and added.

| DMED code | ConceptMap | Target | Mapped |
| :--- | :--- | :--- | :--- |
| Prescription type | [DMED prescription type](ConceptMap-dmed-prescription-type-to-medication-request-category.html) | `outpatient` and UZ Core reimbursable order | 2 of 2 |
| Prescription status | [DMED prescription status](ConceptMap-dmed-prescription-status-to-medication-request-status.html) | MedicationRequest status | 8 of 9; not signed is never sent |
| INN | [DMED INN](ConceptMap-dmed-prescription-inn-to-medication-classification-cm.html) | UZ Core INN, otherwise WHO ATC | 1 171 INN and 2 616 ATC: every INN with active trade names except 8 that no ATC code fits |
| Dose form | [DMED dose form](ConceptMap-dmed-prescription-dose-form-to-medication-doseform-cm.html) | UZ Core dose form | 369 of 372 |
| Route | [DMED route](ConceptMap-dmed-prescription-route-to-fhir-route.html) | SNOMED CT or UZ Core route, otherwise `dosageInstruction.method` | 51 of 56; the other 5 name a method and go to `method` |
| Intake timing | [DMED intake timing](ConceptMap-dmed-prescription-receive-mode-to-event-timing.html) | `timing.repeat.when` | 6 of 7; at any time sends no `when` |
| Frequency period | [DMED frequency period](ConceptMap-dmed-prescription-frequency-period-to-units-of-time.html) | `timing.repeat.periodUnit` | 4 of 4 |
| Cancellation reason | [DMED cancellation reason](ConceptMap-dmed-prescription-cancellation-reason-to-status-reason.html) | SNOMED CT, otherwise `statusReason.text` | 1 of 2; other sends only text |
| Administration method | [DMED administration method](ConceptMap-dmed-administration-method-to-fhir-route.html) | SNOMED CT or UZ Core route, sent in `dosage.route` | 19 of 21 |

The INN map takes the UZ Core INN code when one has the same name or the Pharmaceutical Committee registry names it without doubt, and otherwise the most frequent WHO ATC code among the INN's trade names. The [Pharmaceutical Committee registry ATC](ConceptMap-pharmcom-registry-atc-to-who-atc-cm.html), [dose form](ConceptMap-pharmcom-registry-dose-form-to-medication-doseform-cm.html) and [active substance](ConceptMap-pharmcom-registry-substance-to-inn-cm.html) maps translate registry codes the same way. The older UZ Core DMED route code system uses text codes and is not the source of these route codes.

### Supporting resources {#supporting-resources}

These resources are referenced by the records above.

| Resource | Referenced as | Example | Role |
| :--- | :--- | :--- | :--- |
| Patient | [UZCorePatient](https://dhp.uz/fhir/core/StructureDefinition-uz-core-patient.html) | [example-prescription-patient](Patient-example-prescription-patient.html) | The patient the medicine is for (`subject`, `patient`, `receiver`) |
| Condition | [UZCoreCondition](https://dhp.uz/fhir/core/StructureDefinition-uz-core-condition.html) | [example-prescription-condition](Condition-example-prescription-condition.html) | The indication of the ordinary prescription (`reason`) |
| Condition | [UZCoreCondition](https://dhp.uz/fhir/core/StructureDefinition-uz-core-condition.html) | [example-reimbursement-condition](Condition-example-reimbursement-condition.html) | The diagnosis covered by the reimbursement programme (`reason`) |
| Encounter | [UZCoreEncounter](https://dhp.uz/fhir/core/StructureDefinition-uz-core-encounter.html) | [example-prescription-appointment](Encounter-example-prescription-appointment.html) | The appointment a prescription or treatment course was created in (`encounter`) |
| CarePlan | [UZCoreCarePlan](https://dhp.uz/fhir/core/StructureDefinition-uz-core-careplan.html) | [example-prescription-treatment-course](CarePlan-example-prescription-treatment-course.html) | The treatment course an administration belongs to (`basedOn`) |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/StructureDefinition-uz-core-organization.html) | [example-prescription-organization](Organization-example-prescription-organization.html) | The clinic of the prescriber, reviewer and nurse (`organization` of their roles) |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/StructureDefinition-uz-core-organization.html) | [example-prescription-pharmacy](Organization-example-prescription-pharmacy.html) | The pharmacy (`organization` of the pharmacist role) |
| PractitionerRole | [UZCorePractitionerRole](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner-role.html) | [example-prescriber-role](PractitionerRole-example-prescriber-role.html) | The prescribing family doctor (`requester`, `agent.who`, `signature.who`) |
| PractitionerRole | [UZCorePractitionerRole](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner-role.html) | [example-prescription-reviewer-role](PractitionerRole-example-prescription-reviewer-role.html) | The deputy chief physician who approves reimbursement prescriptions |
| PractitionerRole | [UZCorePractitionerRole](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner-role.html) | [example-pharmacist-role](PractitionerRole-example-pharmacist-role.html) | The pharmacist (`performer.actor` of the dispense) |
| PractitionerRole | [UZCorePractitionerRole](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner-role.html) | [example-nurse-role](PractitionerRole-example-nurse-role.html) | The nurse (`performer.actor` of the administration) |
| Practitioner | [UZCorePractitioner](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner.html) | [example-prescriber](Practitioner-example-prescriber.html) | The family doctor (`practitioner` of the prescriber role) |
| Practitioner | [UZCorePractitioner](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner.html) | [example-prescription-reviewer](Practitioner-example-prescription-reviewer.html) | The reviewer (`practitioner` of the reviewer role) |
| Practitioner | [UZCorePractitioner](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner.html) | [example-prescription-pharmacist](Practitioner-example-prescription-pharmacist.html) | The pharmacist (`practitioner` of the pharmacist role) |
| Practitioner | [UZCorePractitioner](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner.html) | [example-prescription-nurse](Practitioner-example-prescription-nurse.html) | The nurse (`practitioner` of the nurse role) |
