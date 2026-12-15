Instance: dmed-form-066-payment-type-cm
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED Form 066 Payment Type to Coverage Type"
Description: "Maps DMED Form 066 payment types to UZ Core coverage types."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-form-066-payment-type-cm"
* name = "DMEDForm066PaymentTypeCM"
* status = #draft
* experimental = true
* publisher = "Uzinfocom"
* group.source = Canonical(DMEDForm066PaymentTypeCS)
* group.target = $coverage-type
* group.element[+].code = #insurance_311_resolution
* group.element[=].display = "Фонд страхования по ПП-311"
* group.element[=].target[+].code = #covtp-0001-00001
* group.element[=].target[=].display = "State Health Insurance treated case (Resolution No. PQ-311)"
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #insurance_5199_resolution
* group.element[=].display = "Фонд стархования по ПП-5199"
* group.element[=].target[+].code = #covtp-0001-00002
* group.element[=].target[=].display = "State Health Insurance treatment of patients belonging to privileged categories (Resolution No. PQ-5199)"
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #fond_VAQF
* group.element[=].display = "VAQF - Благотворительный общественный фонд"
* group.element[=].target[+].code = #covtp-0001-00014
* group.element[=].target[=].display = "Vaqf Fund"
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #insurance_17_decree
* group.element[=].display = "Фонд страхования по УП-17 от 30.01.2025"
* group.element[=].target[+].code = #covtp-0001-00015
* group.element[=].target[=].display = "State Health Insurance under Decree No. PF-17"
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #local_budget
* group.element[=].display = "Местный бюджет"
* group.element[=].target[+].code = #covtp-0001-00010
* group.element[=].target[=].display = "Local budget"
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #sponsorship
* group.element[=].display = "Спонсорство"
* group.element[=].target[+].code = #covtp-0001-00011
* group.element[=].target[=].display = "Sponsorship"
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #state_nonstate_grant
* group.element[=].display = "Государственные и негосударственные гранты"
* group.element[=].target[+].code = #covtp-0001-00012
* group.element[=].target[=].display = "State and non-state grants"
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #other
* group.element[=].display = "Другие"
* group.element[=].target[+].code = #covtp-0001-00013
* group.element[=].target[=].display = "Other"
* group.element[=].target[=].relationship = #equivalent

Instance: dmed-form-066-social-status-cm
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED Form 066 Social Status to National Social Status"
Description: "Maps DMED Form 066 social status values to UZ Core social status codes."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-form-066-social-status-cm"
* name = "DMEDForm066SocialStatusCM"
* status = #draft
* experimental = true
* publisher = "Uzinfocom"
* group.source = Canonical(DMEDForm066SocialStatusCS)
* group.target = $social-status
* group.element[+].code = #student
* group.element[=].display = "Студент"
* group.element[=].target[+].code = #regis0010.00001
* group.element[=].target[=].display = "Student"
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #working
* group.element[=].display = "Работает"
* group.element[=].target[+].code = #regis0010.00003
* group.element[=].target[=].display = "Employed"
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #not_working
* group.element[=].display = "Не работает"
* group.element[=].target[+].code = #regis0010.00004
* group.element[=].target[=].display = "Unemployed"
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #military
* group.element[=].display = "Военная служба"
* group.element[=].target[+].code = #regis0010.00009
* group.element[=].target[=].display = "Military serviceman"
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #school_student
* group.element[=].display = "Учится в школе"
* group.element[=].target[+].code = #regis0010.00010
* group.element[=].target[=].display = "School student"
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #preferential_category
* group.element[=].display = "Есть льготная категория"
* group.element[=].target[+].code = #regis0010.00011
* group.element[=].target[=].display = "Eligible for benefits"
* group.element[=].target[=].relationship = #equivalent

Instance: dmed-form-066-benefit-category-cm
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED Form 066 Benefit Category to National Benefits"
Description: "Maps DMED Form 066 benefit categories to UZ Core benefit codes."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-form-066-benefit-category-cm"
* name = "DMEDForm066BenefitCategoryCM"
* status = #draft
* experimental = true
* publisher = "Uzinfocom"
* group.source = Canonical(DMEDForm066BenefitCategoryCS)
* group.target = $benefit-cs
* group.element[+].code = #childhood_disability
* group.element[=].target[+].code = #regis0004.00001
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #orphans
* group.element[=].target[+].code = #regis0004.00002
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #disabled_groups_i_ii
* group.element[=].target[+].code = #regis0004.00003
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #war_veterans_1941_1945
* group.element[=].target[+].code = #regis0004.00004
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #unemployed_pensioners
* group.element[=].target[+].code = #regis0004.00005
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #labor_front_participants
* group.element[=].target[+].code = #regis0004.00006
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #chernobyl_liquidators
* group.element[=].target[+].code = #regis0004.00007
* group.element[=].target[=].relationship = #related-to
* group.element[+].code = #international_soldiers
* group.element[=].target[+].code = #regis0004.00008
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #low_income_families
* group.element[=].target[+].code = #regis0004.00009
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #children_with_pathology
* group.element[=].target[+].code = #regis0004.00010
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #conscripts
* group.element[=].target[+].code = #regis0004.00011
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #pregnant_women_with_pathology
* group.element[=].target[+].code = #regis0004.00012
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #endocrine_disease_patients
* group.element[=].target[+].code = #regis0004.00013
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #std_patients
* group.element[=].target[+].code = #regis0004.00014
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #tuberculosis_patients
* group.element[=].target[+].code = #regis0004.00015
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #cancer_patients
* group.element[=].target[+].code = #regis0004.00016
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #hemodialysis_patients
* group.element[=].target[+].code = #regis0004.00017
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #deceased_military_families
* group.element[=].target[+].code = #regis0004.00018
* group.element[=].target[=].relationship = #related-to
* group.element[+].code = #medical_workers
* group.element[=].target[+].code = #regis0004.00019
* group.element[=].target[=].relationship = #source-is-narrower-than-target
* group.element[+].code = #hematological_disease_patients
* group.element[=].target[+].code = #regis0004.00024
* group.element[=].target[=].relationship = #equivalent
