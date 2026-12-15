Instance: doc-form-number
InstanceOf: NamingSystem
Description: "Official form numbers for standardized clinical documents in Uzbekistan"
Usage: #definition
* name = "UzbekistanDocumentFormNumber"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-02-03"
* description = "Form numbers for standardized clinical documents (e.g., 053, 086, 094, 095, 138)"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Composition.identifier or CarePlan.identifier when a document corresponds to a standardized form"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/form-number"
* uniqueId[=].preferred = true

Instance: doc-template-number
InstanceOf: NamingSystem
Description: "Template numbers for clinical document templates in Uzbekistan"
Usage: #definition
* name = "UzbekistanDocumentTemplateNumber"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-02-03"
* description = "Template numbers for clinical document templates (distinct from form numbers)"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Composition.identifier or CarePlan.identifier to identify the template used"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/template-number"
* uniqueId[=].preferred = true




//mine
Instance: organization-code
InstanceOf: NamingSystem
Description: "Retired. Identify an organization by its Soliq tax ID in the UZ Core Organization taxId slice instead."
Usage: #definition
* name = "OrganizationCode"
* status = #retired
* kind = #identifier
* date = "2026-10-28"
* publisher = "UZINFOCOM"
* responsible = "UZINFOCOM"
* description = "Retired local identifier system for organization codes. Identify an organization by its Soliq tax ID instead, in the [UZ Core Organization](https://dhp.uz/fhir/core/StructureDefinition-uz-core-organization.html) `taxId` slice (`https://dhp.uz/fhir/core/sid/org/uz/soliq`)."
* uniqueId[0].type = #uri
* uniqueId[0].value = "https://dhp.uz/fhir/core/sid/uz/organization-code"
* uniqueId[0].preferred = true



Instance: department-code-ns
InstanceOf: NamingSystem
Usage: #definition

* name = "DepartmentCodeNamingSystem"
* status = #active
* kind = #identifier
* date = "2026-05-07"
* publisher = "Uzinfocom"
* responsible = "UZINFOCOM"
* description = "NamingSystem for Uzbekistan department codes"
* uniqueId[0].type = #uri
* uniqueId[0].value = "https://dhp.uz/fhir/core/sid/uz/department-code"
* uniqueId[0].preferred = true


Instance: medical-record-number-system
InstanceOf: NamingSystem
Usage: #definition

* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/medical-record-number-system"
* name = "UzbekistanMedicalRecordNumberSystem"
* status = #active
* kind = #identifier
* date = "2026-12-08"
* publisher = "Uzinfocom"
* responsible = "Uzinfocom"
* description = "This system identifies an inpatient stay. The DMED mapping uses the value of hospitalization.id. Each value must identify a single stay across the DHP, including across sending systems and organizations. Inpatient Forms 003, 027, 066, 066-1, 096 and 097 send it in Encounter.identifier, and Form 027 also in the hospitalization ServiceRequest.identifier, so documents about one stay carry the same value. The printed card number can be shared by different stays and is excluded from this system."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/medical-record-number"
* uniqueId[=].preferred = true

Instance: medical-case-number-system
InstanceOf: NamingSystem
Description: "Identifier system for medical case (outpatient episode) numbers in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/medical-case-number-system"
* name = "UzbekistanMedicalCaseNumberSystem"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Uzinfocom"
* date = "2026-11-23"
* description = "Number of a medical case: the episode of outpatient visits a medical information system (DMED `medical_case_id`) opens for a patient. Medical case numbers and hospitalization identifiers come from different number sequences, so a medical case is never identified in the medical record number system."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Encounter.identifier of the outpatient visit a Form 027 extract is written from"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/medical-case-number"
* uniqueId[=].preferred = true

Instance: screening-identifier-system
InstanceOf: NamingSystem
Description: "Identifier system for the Cervical Cancer Screening Quality Assessment and Monitoring and Early Breast Cancer Detection Information System"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/screening-identifier-system"
* name = "ScreeningIdentifierSystem"
* status = #active
* kind = #identifier
* date = "2026-06-03"
* publisher = "Uzinfocom"
* responsible = "Uzinfocom"
* usage = "Business-identifier system for clinical and administrative records within the Cervical Cancer Screening Quality Assessment and Monitoring and Early Breast Cancer Detection Information System (e.g. Observation, DiagnosticReport, ServiceRequest, Condition, QuestionnaireResponse, PractitionerRole). Person identities use the pid/pro systems instead."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* uniqueId[0].type = #uri
* uniqueId[0].value = "https://dhp.uz/fhir/core/sid/doc/uz/screening"
* uniqueId[0].preferred = true

Instance: screening-patient-identifier-system
InstanceOf: NamingSystem
Description: "Patient identifier system for the Cervical Cancer Screening Quality Assessment and Monitoring and Early Breast Cancer Detection Information System"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/screening-patient-identifier-system"
* name = "ScreeningPatientIdentifierSystem"
* status = #active
* kind = #identifier
* date = "2026-06-24"
* publisher = "Uzinfocom"
* responsible = "Uzinfocom"
* usage = "Identifier assigned to patients by the screening information system. Follows the dhp.uz patient identifier namespace (sid/pid)."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* uniqueId[0].type = #uri
* uniqueId[0].value = "https://dhp.uz/fhir/core/sid/pid/uz/screening"
* uniqueId[0].preferred = true

Instance: screening-practitioner-identifier-system
InstanceOf: NamingSystem
Description: "Practitioner identifier system for the Cervical Cancer Screening Quality Assessment and Monitoring and Early Breast Cancer Detection Information System"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/screening-practitioner-identifier-system"
* name = "ScreeningPractitionerIdentifierSystem"
* status = #active
* kind = #identifier
* date = "2026-06-24"
* publisher = "Uzinfocom"
* responsible = "Uzinfocom"
* usage = "Identifier assigned to healthcare professionals by the screening information system. Follows the dhp.uz practitioner identifier namespace (sid/pro)."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* uniqueId[0].type = #uri
* uniqueId[0].value = "https://dhp.uz/fhir/core/sid/pro/uz/screening"
* uniqueId[0].preferred = true

Instance: antenatal-card-number-system
InstanceOf: NamingSystem
Description: "Identifier system for antenatal (pregnant woman individual) card numbers (Form 111) in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/antenatal-card-number-system"
* name = "UzbekistanAntenatalCardNumber"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-08-18"
* description = "Registration number of the individual card of a pregnant and postpartum woman (Form 111), assigned by the women's consultation (ayollar maslahatxonasi)."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in EpisodeOfCare.identifier for the antenatal episode of care corresponding to Form 111"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/antenatal-card-number"
* uniqueId[=].preferred = true

Instance: medical-certificate-number-system
InstanceOf: NamingSystem
Description: "Identifier system for medical certificate (tibbiy ma'lumotnoma) numbers in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/medical-certificate-number-system"
* name = "UzbekistanMedicalCertificateNumber"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-10-29"
* description = "Number printed on a medical certificate (tibbiy ma'lumotnoma, MA'LUMOTNOMA №), assigned by the issuing organization. The value starts with the form number (e.g., 044-2026-001), so certificates of different forms share this system without colliding."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Composition.identifier[certificateNumber] for medical certificates such as Form 044"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/medical-certificate-number"
* uniqueId[=].preferred = true

Instance: sick-leave-number-system
InstanceOf: NamingSystem
Description: "Identifier system for sick leave certificate numbers (листок нетрудоспособности, ЛН) in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/sick-leave-number-system"
* name = "UzbekistanSickLeaveNumber"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-07-20"
* description = "Certificate series and number of a sick leave document (Номер ЛН), assigned when the листок нетрудоспособности is issued."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in CarePlan.identifier[series] for the sick leave certificate number (e.g., 01ТШ 005591125)"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/sickleave"
* uniqueId[=].preferred = true

Instance: narko-identifier
InstanceOf: NamingSystem
Description: "Identifier system for NARKO registration numbers in Uzbekistan"
Usage: #definition

* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/narko-identifier"
* name = "UzbekistanNARKOIdentifier"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-02-03"
* description = "Identifier namespace used for NARKO registration identifiers in Uzbekistan"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in EpisodeOfCare.identifier when referencing NARKO registration identifiers"

* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/reg/uz/narco"
* uniqueId[=].preferred = true

Instance: psychiatry-identifier
InstanceOf: NamingSystem
Description: "Identifier system for Psychiatry registration numbers in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/psychiatry-identifier"
* name = "UzbekistanPsychiatryIdentifier"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-02-03"
* description = "Identifier namespace used for Psychiatry registration identifiers in Uzbekistan"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in EpisodeOfCare.identifier when referencing Psychiatry registration identifiers"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/reg/uz/psychiatry"
* uniqueId[=].preferred = true

Instance: cancer-identifier-system
InstanceOf: NamingSystem
Description: "Identifier system for cancer registry identifiers in Uzbekistan"
Usage: #definition

* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/cancer-identifier-system"
* name = "UzbekistanCancerIdentifier"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-08-14"
* description = "Identifier system for identifying cancer-related records and patients within the Uzbekistan cancer registry."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used for identifiers related to cancer registry records in the Uzbekistan healthcare information system."
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/reg/uz/cancer"
* uniqueId[=].preferred = true

Instance: hepatitis-identifier
InstanceOf: NamingSystem
Description: "Official identifier system for hepatitis-related records in Uzbekistan"
Usage: #definition

* name = "UzbekistanHepatitisIdentifier"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-08-27"
* description = "Identifier system used for hepatitis-related records in the Digital Health Platform of Uzbekistan"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used to identify hepatitis-related records and questionnaires in Uzbekistan"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/reg/uz/hepatitis"
Instance: dmed-prescription-identifier-system
InstanceOf: NamingSystem
Usage: #definition
Title: "DMED Prescription Identifier System"
Description: "Business identifier assigned to an electronic prescription by DMED."
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/dmed-prescription-identifier-system"
* name = "DMEDPrescriptionIdentifierSystem"
* status = #active
* kind = #identifier
* date = "2026-09-17"
* publisher = "Uzinfocom"
* responsible = "DMED"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in PrescriptionMedicationRequest.identifier for the number field shown by DMED. Prescription type is exchanged separately and consumers must not infer it from an undocumented number format."
* uniqueId[0].type = #uri
* uniqueId[=].value = $dmed-prescription-id
* uniqueId[=].preferred = true

Instance: dmed-prescription-uuid-system
InstanceOf: NamingSystem
Usage: #definition
Title: "DMED Prescription UUID System"
Description: "Technical UUID assigned to a prescription by the DMED Prescription API."
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/dmed-prescription-uuid-system"
* name = "DMEDPrescriptionUUIDSystem"
* status = #active
* kind = #identifier
* date = "2026-09-17"
* publisher = "Uzinfocom"
* responsible = "DMED"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used as an additional MedicationRequest.identifier for the uuid field returned by the DMED Prescription API."
* uniqueId[0].type = #uri
* uniqueId[=].value = $dmed-prescription-uuid
* uniqueId[=].preferred = true

Instance: dmed-medication-identifier-system
InstanceOf: NamingSystem
Usage: #definition
Title: "DMED Medication Dictionary Identifier System"
Description: "Identifier assigned to a medication dictionary entry used by DMED Prescription."
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/dmed-medication-identifier-system"
* name = "DMEDMedicationIdentifierSystem"
* status = #active
* kind = #identifier
* date = "2026-09-17"
* publisher = "Uzinfocom"
* responsible = "DMED"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in PrescriptionMedication.identifier in addition to national pharmaceutical identifiers carried by UZCoreMedication."
* uniqueId[0].type = #uri
* uniqueId[=].value = $dmed-medication-id
* uniqueId[=].preferred = true

Instance: dmed-dispense-identifier-system
InstanceOf: NamingSystem
Usage: #definition
Title: "DMED Medication Dispense Identifier System"
Description: "Identifier assigned to a medication dispense event received from DMED or a connected pharmacy system."
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/dmed-dispense-identifier-system"
* name = "DMEDDispenseIdentifierSystem"
* status = #active
* kind = #identifier
* date = "2026-09-17"
* publisher = "Uzinfocom"
* responsible = "DMED"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* uniqueId[0].type = #uri
* uniqueId[=].value = $dmed-dispense-id
* uniqueId[=].preferred = true

Instance: dmed-administration-identifier-system
InstanceOf: NamingSystem
Usage: #definition
Title: "DMED Medication Administration Identifier System"
Description: "Identifier assigned to a medication administration event performed by healthcare personnel."
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/dmed-administration-identifier-system"
* name = "DMEDAdministrationIdentifierSystem"
* status = #active
* kind = #identifier
* date = "2026-09-17"
* publisher = "Uzinfocom"
* responsible = "DMED"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* uniqueId[0].type = #uri
* uniqueId[=].value = $dmed-administration-id
* uniqueId[=].preferred = true

Instance: dmed-treatment-item-identifier-system
InstanceOf: NamingSystem
Usage: #definition
Title: "DMED Treatment Course Stock Item Identifier System"
Description: "Identifier of a DMED ward stock item administered in a treatment course. One stock item is one batch of a medicine."
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/dmed-treatment-item-identifier-system"
* name = "DMEDTreatmentItemIdentifierSystem"
* status = #active
* kind = #identifier
* date = "2026-12-01"
* publisher = "Uzinfocom"
* responsible = "DMED"
* description = "DMED ward stock item identifier. The value is the DMED ID of the stock item, which represents one batch of a medicine."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* uniqueId[0].type = #uri
* uniqueId[=].value = $dmed-treatment-item-id
* uniqueId[=].preferred = true

Instance: blood-registration-number-system
InstanceOf: NamingSystem
Description: "Identifier system for blood service registration numbers in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/blood-registration-number-system"
* name = "UzbekistanBloodRegistrationNumber"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-11-12"
* description = "Number assigned by a blood service when it registers a person as a blood donor or a recipient."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Observation.identifier[registrationNumber] of the Blood Service Registration Observation"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/blood-registration"
* uniqueId[=].preferred = true

Instance: blood-service-request-number-system
InstanceOf: NamingSystem
Description: "Identifier system for blood service request numbers in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/blood-service-request-number-system"
* name = "UzbekistanBloodServiceRequestNumber"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-11-16"
* description = "Number assigned by a blood service to an individual laboratory or blood component processing request."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in ServiceRequest.identifier[orderNumber]. The value must be unique within the issuing organization, identified in Identifier.assigner."
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/blood-service-request"
* uniqueId[=].preferred = true

Instance: sanitary-sampling-act-number-system
InstanceOf: NamingSystem
Description: "Identifier system for sanitary sampling act numbers in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/sanitary-sampling-act-number-system"
* name = "UzbekistanSanitarySamplingActNumber"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-12-03"
* description = "Number of a sampling act assigned in the LIS SES."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in ServiceRequest.identifier of the Sanitary Laboratory ServiceRequest"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act"
* uniqueId[=].preferred = true

Instance: sanitary-sample-number-system
InstanceOf: NamingSystem
Description: "Identifier system for sanitary sample numbers in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/sanitary-sample-number-system"
* name = "UzbekistanSanitarySampleNumber"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-12-03"
* description = "Number (QR code) of a sample taken by the SES, assigned in the LIS SES."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Specimen.identifier of the Sanitary Laboratory Specimen"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sample"
* uniqueId[=].preferred = true

Instance: sanitary-lab-accession-number-system
InstanceOf: NamingSystem
Description: "Identifier system for sanitary laboratory accession numbers in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/sanitary-lab-accession-number-system"
* name = "UzbekistanSanitaryLabAccessionNumber"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-12-03"
* description = "Registration number given to a sample by the sanitary laboratory when it receives the sample."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Specimen.accessionIdentifier of the Sanitary Laboratory Specimen. The value must be unique within the laboratory, identified in Identifier.assigner."
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-accession"
* uniqueId[=].preferred = true

Instance: sanitary-lab-result-number-system
InstanceOf: NamingSystem
Description: "Identifier system for sanitary laboratory result numbers in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/sanitary-lab-result-number-system"
* name = "UzbekistanSanitaryLabResultNumber"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-12-03"
* description = "Identifier of one indicator result in the LIS SES."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Observation.identifier of the Sanitary Laboratory Result Observation"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-result"
* uniqueId[=].preferred = true

Instance: sanitary-lab-report-number-system
InstanceOf: NamingSystem
Description: "Identifier system for sanitary laboratory report numbers in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/sanitary-lab-report-number-system"
* name = "UzbekistanSanitaryLabReportNumber"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-12-03"
* description = "Number of the examination report of a sample in the LIS SES."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in DiagnosticReport.identifier of the Sanitary Laboratory DiagnosticReport"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-report"
* uniqueId[=].preferred = true

Instance: ambulance-call-card-number-system
InstanceOf: NamingSystem
Description: "Identifier system for ambulance call card numbers in Uzbekistan"
Usage: #definition
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/ambulance-call-card-number-system"
* name = "UzbekistanAmbulanceCallCardNumber"
* status = #active
* kind = #identifier
* publisher = "Uzinfocom"
* responsible = "Ministry of Health of the Republic of Uzbekistan"
* date = "2026-11-25"
* description = "Call card number assigned to an emergency medical service (ambulance) call in the ambulance MIS. The number has three parts, as in `01.CM5742/26`: the region code before the dot, which is the region's vehicle registration code (for example `01` Tashkent, `30` Samarkand, `95` Republic of Karakalpakstan); a sequential number after the dot, which starts from `AA0000` and restarts every year; and the last two digits of the year after the slash (`26` for 2026). Because the region code and the year are part of the number, it is unique across Uzbekistan: send the whole number as `value`, exactly as the ambulance MIS issues it."
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* usage = "Used in Encounter.identifier of the Ambulance Encounter"
* uniqueId[0].type = #uri
* uniqueId[=].value = "https://dhp.uz/fhir/core/sid/doc/uz/ambulance-call-card"
* uniqueId[=].preferred = true

Instance: dmed-treatment-course-identifier-system
InstanceOf: NamingSystem
Usage: #definition
Title: "DMED Treatment Course Identifier System"
Description: "Identifier of a DMED treatment course. A medication administration carries it whether or not DHP has the course CarePlan."
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/dmed-treatment-course-identifier-system"
* name = "DMEDTreatmentCourseIdentifierSystem"
* status = #active
* kind = #identifier
* date = "2026-12-01"
* publisher = "Uzinfocom"
* responsible = "DMED"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* uniqueId[0].type = #uri
* uniqueId[=].value = $dmed-treatment-course-id
* uniqueId[=].preferred = true

Instance: dmed-treatment-course-order-identifier-system
InstanceOf: NamingSystem
Usage: #definition
Title: "DMED Treatment Course Order Identifier System"
Description: "Identifier of a medication order within a DMED treatment course. Each administration of that order carries it."
* url = "https://terminology.dhp.uz/fhir/integrations/NamingSystem/dmed-treatment-course-order-identifier-system"
* name = "DMEDTreatmentCourseOrderIdentifierSystem"
* status = #active
* kind = #identifier
* date = "2026-12-01"
* publisher = "Uzinfocom"
* responsible = "DMED"
* jurisdiction = urn:iso:std:iso:3166#UZ "Uzbekistan"
* uniqueId[0].type = #uri
* uniqueId[=].value = $dmed-treatment-course-order-id
* uniqueId[=].preferred = true
