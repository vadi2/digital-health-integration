// Source code systems for DMED Form 066 enum values captured from the DMED web client on 2026-09-10.
// The original codes and Russian labels are intentionally preserved for lossless source-system exchange.

CodeSystem: DMEDForm066MedicalCareFormCS
Id: dmed-form-066-medical-care-form-cs
Title: "DMED Form 066 Medical Care Form"
Description: "DMED Form 066 medical care form codes."
* insert OriginalCodeSystemDraft(dmed-form-066-medical-care-form-cs)
* ^language = #ru
* #emergency "Экстренная"
* #planned "Плановая"
* #transferred "Переведен из другого учреждения"
* #urgent "Неотложная"

CodeSystem: DMEDForm066UrgencyTimeCS
Id: dmed-form-066-urgency-time-cs
Title: "DMED Form 066 Urgency Time"
Description: "DMED Form 066 urgency time codes."
* insert OriginalCodeSystemDraft(dmed-form-066-urgency-time-cs)
* ^language = #ru
* #after_24_hours "После 24 часов"
* #before_24_hours "В течение 7-24 часов"
* #first_6_hours "В течение первых 6 часов"

CodeSystem: DMEDForm066BedTypeCS
Id: dmed-form-066-bed-type-cs
Title: "DMED Form 066 Bed Type"
Description: "DMED Form 066 bed type codes."
* insert OriginalCodeSystemDraft(dmed-form-066-bed-type-cs)
* ^language = #ru
* #geriatrics "Гериатрия"
* #infectious_diseases "Инфекционные заболевания"
* #narcology_psychiatry "Наркология-психиатрия"
* #obstetrics_gynecology "Акушеро-гинекологический"
* #other "Другие"
* #pediatric "Педиатрический"
* #resuscitation "Реанимационный (интенсивная терапия)"
* #surgical "Хирургический"
* #therapeutic "Терапевтический"

CodeSystem: DMEDForm066TreatmentOutcomeCS
Id: dmed-form-066-treatment-outcome-cs
Title: "DMED Form 066 Treatment Outcome"
Description: "DMED Form 066 treatment outcome codes."
* insert OriginalCodeSystemDraft(dmed-form-066-treatment-outcome-cs)
* ^language = #ru
* #better "Стало лучше"
* #death_certificate "Констатация смерти"
* #deterioration "Ухудшение"
* #no_change "Без изменений"
* #recovered "Выздоровел"

CodeSystem: DMEDForm066PaymentTypeCS
Id: dmed-form-066-payment-type-cs
Title: "DMED Form 066 Payment Type"
Description: "DMED Form 066 payment type codes."
* insert OriginalCodeSystemDraft(dmed-form-066-payment-type-cs)
* ^language = #ru
* #fond_VAQF "VAQF - Благотворительный общественный фонд"
* #insurance_17_decree "Фонд страхования по УП-17 от 30.01.2025"
* #insurance_311_resolution "Фонд страхования по ПП-311"
* #insurance_5199_resolution "Фонд стархования по ПП-5199"
* #local_budget "Местный бюджет"
* #other "Другие"
* #sponsorship "Спонсорство"
* #state_nonstate_grant "Государственные и негосударственные гранты"

CodeSystem: DMEDForm066TuberculosisResistanceCS
Id: dmed-form-066-tuberculosis-resistance-cs
Title: "DMED Form 066 Tuberculosis Treatment Resistance"
Description: "DMED Form 066 tuberculosis treatment resistance codes."
* insert OriginalCodeSystemDraft(dmed-form-066-tuberculosis-resistance-cs)
* ^language = #ru
* #extremely_resistant "Чрезвычайная резистентность"
* #monoresistant "Монорезистентность"
* #multiresistant "Мультирезистентность"
* #not_resistant "Чувствителен"
* #polyresistant "Полирезистентность"

CodeSystem: DMEDForm066SocialStatusCS
Id: dmed-form-066-social-status-cs
Title: "DMED Form 066 Social Status"
Description: "DMED Form 066 social status codes."
* insert OriginalCodeSystemDraft(dmed-form-066-social-status-cs)
* ^language = #ru
* #military "Военная служба"
* #not_working "Не работает"
* #preferential_category "Есть льготная категория"
* #school_student "Учится в школе"
* #student "Студент"
* #working "Работает"

CodeSystem: DMEDForm066BenefitCategoryCS
Id: dmed-form-066-benefit-category-cs
Title: "DMED Form 066 Benefit Category"
Description: "DMED Form 066 benefit category codes."
* insert OriginalCodeSystemDraft(dmed-form-066-benefit-category-cs)
* ^language = #ru
* #cancer_patients "Лица, страдающие онкологическими заболеваниями"
* #chernobyl_liquidators "Лица, участвовавшие в ликвидации последствий аварии на Чернобыльской АЭС, а также проходившие военную службу на ядерном полигоне"
* #childhood_disability "Лица с инвалидностью с детства"
* #children_with_pathology "Дети с патологией в возрасте до 18 лет"
* #conscripts "Лица в возрасте 18–27 лет, направленные призывными комиссиями"
* #deceased_military_families "Члены семей отдельных военнослужащих и работников, погибших при защите Родины и обеспечении мира и спокойствия в стране"
* #disabled_groups_i_ii "Лица с инвалидностью I и II групп"
* #endocrine_disease_patients "Лица, страдающие эндокринными заболеваниями"
* #hematological_disease_patients "Лица, страдающие гематологическими заболеваниями"
* #hemodialysis_patients "Пациенты, получающие программный гемодиализ"
* #international_soldiers "Воины-интернационалисты"
* #labor_front_participants "Участники трудового фронта в период войны 1941–1945 годов"
* #low_income_families "Члены семей, включённых в Социальный реестр"
* #medical_workers "Медицинские и фармацевтические работники, имеющие стаж работы не менее 3 лет в государственных медицинских учреждениях"
* #orphans "Дети-сироты"
* #pregnant_women_with_pathology "Беременные женщины с патологией"
* #std_patients "Лица, страдающие заболеваниями, передаваемыми половым путём"
* #tuberculosis_patients "Лица, страдающие туберкулёзом"
* #unemployed_pensioners "Неработающие лица, вышедшие на пенсию по возрасту, а также неработающие лица, вышедшие на пенсию за выслугу лет в отдельных силовых структурах"
* #war_veterans_1941_1945 "Инвалиды и участники войны 1941–1945 годов, а также приравненные к ним лица"
