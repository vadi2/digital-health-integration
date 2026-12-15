Instance: dmed-form-066-medical-care-form-cm
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED Form 066 Medical Care Form to Encounter Priority"
Description: "Maps DMED Form 066 medical care form values to Encounter priority codes."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-form-066-medical-care-form-cm"
* name = "DMEDForm066MedicalCareFormCM"
* status = #draft
* experimental = true
* publisher = "Uzinfocom"
* group[+].source = Canonical(DMEDForm066MedicalCareFormCS)
* group[=].target = $v3ActPriority
* group[=].element[+].code = #emergency
* group[=].element[=].display = "Экстренная"
* group[=].element[=].target[+].code = #EM
* group[=].element[=].target[=].display = "emergency"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #planned
* group[=].element[=].display = "Плановая"
* group[=].element[=].target[+].code = #EL
* group[=].element[=].target[=].display = "elective"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #urgent
* group[=].element[=].display = "Неотложная"
* group[=].element[=].target[+].code = #UR
* group[=].element[=].target[=].display = "urgent"
* group[=].element[=].target[=].relationship = #equivalent
* group[+].source = Canonical(DMEDForm066MedicalCareFormCS)
* group[=].target = $encounter-local-priority-cs
* group[=].element[+].code = #transferred
* group[=].element[=].display = "Переведен из другого учреждения"
* group[=].element[=].target[+].code = #transferred
* group[=].element[=].target[=].display = "Transferred from another facility"
* group[=].element[=].target[=].relationship = #equivalent

Instance: dmed-form-066-urgency-time-cm
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED Form 066 Urgency Time to Disease/Injury Delay"
Description: "Maps DMED Form 066 urgency time values to the Form 066 disease or injury delay codes."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-form-066-urgency-time-cm"
* name = "DMEDForm066UrgencyTimeCM"
* status = #draft
* experimental = true
* publisher = "Uzinfocom"
* group.source = Canonical(DMEDForm066UrgencyTimeCS)
* group.target = Canonical(DiseaseInjuryDelayCS)
* group.element[+].code = #first_6_hours
* group.element[=].display = "В течение первых 6 часов"
* group.element[=].target[+].code = #delay0001_00001
* group.element[=].target[=].display = "Within first 6 hours"
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #before_24_hours
* group.element[=].display = "В течение 7-24 часов"
* group.element[=].target[+].code = #delay0001_00002
* group.element[=].target[=].display = "Within 7-24 hours"
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #after_24_hours
* group.element[=].display = "После 24 часов"
* group.element[=].target[+].code = #delay0001_00003
* group.element[=].target[=].display = "After 24 hours"
* group.element[=].target[=].relationship = #equivalent

Instance: dmed-form-066-bed-type-cm
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED Form 066 Bed Type to Organizational Specialization"
Description: "Maps DMED Form 066 bed types to UZ Core organizational specialization codes."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-form-066-bed-type-cm"
* name = "DMEDForm066BedTypeCM"
* status = #draft
* experimental = true
* publisher = "Uzinfocom"
* group.source = Canonical(DMEDForm066BedTypeCS)
* group.target = $location-form
* group.element[+].code = #therapeutic
* group.element[=].display = "Терапевтический"
* group.element[=].target[+].code = #101.0
* group.element[=].target[=].display = "Therapy"
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #pediatric
* group.element[=].display = "Педиатрический"
* group.element[=].target[+].code = #170.0
* group.element[=].target[=].display = "Pediatrics (somatic)"
* group.element[=].target[=].relationship = #related-to
* group.element[+].code = #surgical
* group.element[=].display = "Хирургический"
* group.element[=].target[+].code = #122.0
* group.element[=].target[=].display = "Adult Surgery"
* group.element[=].target[=].relationship = #source-is-broader-than-target
* group.element[=].target[+].code = #123.0
* group.element[=].target[=].display = "Pediatric Surgery"
* group.element[=].target[=].relationship = #source-is-broader-than-target
* group.element[+].code = #obstetrics_gynecology
* group.element[=].display = "Акушеро-гинекологический"
// DMED does not distinguish obstetrics from gynecology in this bed type; it maps to obstetrics (#148.0).
* group.element[=].target[+].code = #148.0
* group.element[=].target[=].display = "For pregnant women, women in labor and postpartum women (except pregnancy pathologies)"
* group.element[=].target[=].relationship = #source-is-broader-than-target
* group.element[+].code = #resuscitation
* group.element[=].display = "Реанимационный (интенсивная терапия)"
* group.element[=].target[+].code = #174.0
* group.element[=].target[=].display = "Intensive care for adults"
* group.element[=].target[=].relationship = #source-is-broader-than-target
* group.element[=].target[+].code = #175.0
* group.element[=].target[=].display = "Children's intensive care"
* group.element[=].target[=].relationship = #source-is-broader-than-target
* group.element[+].code = #infectious_diseases
* group.element[=].display = "Инфекционные заболевания"
* group.element[=].target[+].code = #112.0
* group.element[=].target[=].display = "Adult Infectious Diseases"
* group.element[=].target[=].relationship = #source-is-broader-than-target
* group.element[=].target[+].code = #113.0
* group.element[=].target[=].display = "Pediatric Infectious Diseases"
* group.element[=].target[=].relationship = #source-is-broader-than-target
* group.element[+].code = #narcology_psychiatry
* group.element[=].display = "Наркология-психиатрия"
// DMED has one bed type for narcology and psychiatry; it maps to adult psychiatry (#157.0).
* group.element[=].target[+].code = #157.0
* group.element[=].target[=].display = "Adult psychiatry (psychoneurology)"
* group.element[=].target[=].relationship = #source-is-broader-than-target
* group.element[+].code = #other
* group.element[=].display = "Другие"
* group.element[=].target[+].code = #172.0
* group.element[=].target[=].display = "Other for adults"
* group.element[=].target[=].relationship = #source-is-broader-than-target
* group.element[=].target[+].code = #173.0
* group.element[=].target[=].display = "Other for children"
* group.element[=].target[=].relationship = #source-is-broader-than-target
* group.element[+].code = #geriatrics
* group.element[=].display = "Гериатрия"
* group.element[=].target[+].code = #176.0
* group.element[=].target[=].display = "Geriatrics for adults"
* group.element[=].target[=].relationship = #equivalent

Instance: dmed-form-066-treatment-outcome-cm
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED Form 066 Treatment Outcome to Encounter Subject Status"
Description: "Maps DMED Form 066 treatment outcome values to Encounter subject status codes. The death certificate value has no target, because a death is sent as the discharge disposition."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-form-066-treatment-outcome-cm"
* name = "DMEDForm066TreatmentOutcomeCM"
* status = #draft
* experimental = true
* publisher = "Uzinfocom"
* group[+].source = Canonical(DMEDForm066TreatmentOutcomeCS)
* group[=].target = $encounter-local-subject-status-cs
* group[=].element[+].code = #better
* group[=].element[=].display = "Стало лучше"
* group[=].element[=].target[+].code = #loc-cs-002
* group[=].element[=].target[=].display = "Improved"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #deterioration
* group[=].element[=].display = "Ухудшение"
* group[=].element[=].target[+].code = #loc-cs-004
* group[=].element[=].target[=].display = "Worsened"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #no_change
* group[=].element[=].display = "Без изменений"
* group[=].element[=].target[+].code = #loc-cs-003
* group[=].element[=].target[=].display = "Unchanged"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recovered
* group[=].element[=].display = "Выздоровел"
* group[=].element[=].target[+].code = #loc-cs-001
* group[=].element[=].target[=].display = "Recovered"
* group[=].element[=].target[=].relationship = #equivalent
* group[+].source = Canonical(DMEDForm066TreatmentOutcomeCS)
* group[=].target = $encounter-local-subject-status-cs
* group[=].element[+].code = #death_certificate
* group[=].element[=].display = "Констатация смерти"
* group[=].element[=].noMap = true

Instance: dmed-form-066-tuberculosis-resistance-cm
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED Form 066 Tuberculosis Resistance to Drug Susceptibility"
Description: "Maps DMED Form 066 tuberculosis treatment resistance values to the Form 066 tuberculosis drug susceptibility codes."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-form-066-tuberculosis-resistance-cm"
* name = "DMEDForm066TuberculosisResistanceCM"
* status = #draft
* experimental = true
* publisher = "Uzinfocom"
* group.source = Canonical(DMEDForm066TuberculosisResistanceCS)
* group.target = Canonical(TBDrugSensitivityCS)
* group.element[+].code = #not_resistant
* group.element[=].display = "Чувствителен"
* group.element[=].target[+].code = #Tub-004-001
* group.element[=].target[=].display = "Drug-sensitive"
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #monoresistant
* group.element[=].display = "Монорезистентность"
* group.element[=].target[+].code = #Tub-004-002
* group.element[=].target[=].display = "Mono-resistant"
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #polyresistant
* group.element[=].display = "Полирезистентность"
* group.element[=].target[+].code = #Tub-004-003
* group.element[=].target[=].display = "Poly-resistant"
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #multiresistant
* group.element[=].display = "Мультирезистентность"
* group.element[=].target[+].code = #Tub-004-004
* group.element[=].target[=].display = "Multidrug-resistant (MDR-TB)"
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #extremely_resistant
* group.element[=].display = "Чрезвычайная резистентность"
* group.element[=].target[+].code = #Tub-004-005
* group.element[=].target[=].display = "Extensively drug-resistant (XDR-TB)"
* group.element[=].target[=].relationship = #equivalent
