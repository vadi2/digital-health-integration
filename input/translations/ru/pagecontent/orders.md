<style>
/* Even, full-width mapping tables (sections vary in column count). */
.col-12 table { table-layout: fixed; width: 100%; }
.col-12 th, .col-12 td { overflow-wrap: anywhere; word-break: break-word; vertical-align: top; }
</style>

> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

На этой странице описано, как направление на лечение за счёт государства и его согласование представляются в виде ресурсов FHIR.

### Обзор {#overview}

Orders охватывает направления на лечение за счёт государства и этапы согласования от направившего врача до госпитализации и выписки в соответствии с порядком направления в системе государственного медицинского страхования (Приложение 1 к Постановлению Кабинета Министров № 694 от 04.11.2025). Данные добавляются в DHP в виде отдельных, атомарных FHIR-ресурсов. Ресурсы соответствуют профилям Orders, ссылки на которые приведены в каждом разделе, а в остальных случаях - профилям [UZ Core](https://dhp.uz/fhir/core/en/artifacts.html).

Направление содержит цель, клиническую специальность, к которой оно обращено, диагноз и правовые основания, по которым лечение финансируется государством. Там, где существует стандартное понятие, оно используется напрямую: SNOMED CT для кода направления и специальности, МКБ-10 для диагноза и LOINC для параметра основания лечения и разделов выписного эпикриза. Цель направления, критерии SBDL и основания лечения, бизнес-статусы согласования и их причины, а также постановления о финансировании специфичны для узбекского порядка и используют локальные коды с узбекскими, русскими и английскими обозначениями. В каждом разделе ниже приведены управляющий профиль, конкретный пример ресурса и таблица со справочником и примером кода для каждого поля, содержащего код.

Типичная запись связывает воедино: само [направление](#making-a-referral), подтверждающую его [льготу](#recording-the-benefit), по одной [задаче согласования](#tracking-approval) на каждый этап и [выписной эпикриз](#discharge-summary), составляемый при выписке пациента из стационара. Все ресурсы указывают одного и того же [пациента](#supporting-resources).

<div>{% include orders-model-ru.svg %}</div><br clear="all"/>

### Оформление направления (ServiceRequest) {#making-a-referral}

Направление на диагностику или лечение за счёт государства. Один ServiceRequest содержит цель направления и специальность в `category`, диагноз МКБ-10 и критерий SBDL как отдельные повторения `reason`, а основание лечения - как параметр детализации заказа.

Профиль: [OrdersServiceRequest](StructureDefinition-orders-servicerequest.html)

Пример: [example-orders-hospitalization-referral](ServiceRequest-example-orders-hospitalization-referral.html)

| Записываемая информация | Справочник | Пример кода | Где хранится |
| :--- | :--- | :--- | :--- |
| Идентификатор направления | - | `urn:uuid:90cae480-b963-469d-a2d0-5c5af6b00318` (при наличии обязательны и `system`, и `value`) | `identifier` |
| Статус | [ServiceRequestStatusVS](https://dhp.uz/fhir/core/ValueSet-service-request-status-vs.html) | `active` | `status` |
| Намерение | [RequestIntentVS](https://dhp.uz/fhir/core/ValueSet-request-intent-vs.html) | `order` | `intent` |
| Категория услуги | [ServiceRequestCategoriesVS](https://dhp.uz/fhir/core/ValueSet-service-request-categories-vs.html) | `SNOMED CT#32485007` (Admission to hospital) | `category[dhpCategory]` |
| Цель направления | [OrdersServiceRequestReferralPurposeVS](ValueSet-orders-service-request-referral-purpose-vs.html) | `orders-service-request-referral-purpose-cs#purpose-0001-0003` (Лечение) | `category[referralPurpose]` |
| Специальность | [OrdersServiceRequestSpecialtyVS](ValueSet-orders-service-request-specialty-vs.html) | `SNOMED CT#394612005` (Urology) | `category[specialty]` |
| Запрашиваемая услуга | [ServiceRequestCodeVS](https://dhp.uz/fhir/core/ValueSet-service-request-code-vs.html), дополнительно [OrdersServiceRequestCodeVS](ValueSet-orders-service-request-code-vs.html) | `SNOMED CT#310449005` (Referral to hospital) | `code` |
| Приоритет | [RequestPriorityVS](https://dhp.uz/fhir/core/ValueSet-request-priority-vs.html) | `routine` | `priority` |
| Диагноз (МКБ-10) | [ConditionCodeVS](https://dhp.uz/fhir/core/ValueSet-condition-code-vs.html) | `ICD-10#N20.0` | `reason[icd10]` |
| Критерий SBDL | [OrdersSBDLVS](ValueSet-orders-sbdl-vs.html) | `orders-sbdl-cs#SBDL-000001-0` (Одиночный камень почки (неосложнённое течение)) | `reason[sbdl]` |
| Основание лечения | [OrdersServiceRequestBasisVS](ValueSet-orders-service-request-basis-vs.html) | `orders-service-request-basis-cs#basis-0001-00001` (Одиночный камень почки (неосложнённое течение)) | `orderDetail.parameter[basis].valueCodeableConcept`, `code` зафиксирован как `LOINC#86947-9` |
| Тип оплаты | [PaymentTypeVS](https://dhp.uz/fhir/core/ValueSet-payment-type-vs.html) | `payment-type-cs#paytype-0001-0004` (Государственный тариф) | `extension[paymentType]` |
| Постановление о финансировании | [OrdersFundingResolutionVS](ValueSet-orders-funding-resolution-vs.html) | `orders-funding-resolution-cs#paytype-0001-0006` (ПП № 5199) | `extension[fundingResolution]` |
| Запрошенный период | - | с `2026-03-10` по `2026-03-31` | `occurrencePeriod` |
| Дата оформления | - | `2026-03-05T13:00:00+05:00` | `authoredOn` |
| Направивший врач | - | ссылка на [PractitionerRole](#supporting-resources) | `requester` |
| Принимающая служба | - | ссылка на [HealthcareService](#supporting-resources) | `performer` |
| Пациент | - | ссылка на [Patient](#supporting-resources) | `subject` |
| Льгота | - | ссылка на [Observation](#recording-the-benefit) | `supportingInfo` |

Диагноз МКБ-10 и критерий SBDL передаются отдельными повторениями `reason`, потому что UZ Core фиксирует систему каждого кодирования в `reason[icd10]` как МКБ-10, и кодирование SBDL не может находиться в этом срезе. Критерий SBDL и основание лечения применяются только к лечению за счёт государства по соответствующему диагнозу, в остальных случаях их не указывают.

`extension[paymentType]` сохраняет унаследованный тип оплаты UZ Core. Постановления 5199 и 311 являются дополнительными правовыми основаниями финансирования и передаются в расширении [OrdersFundingResolution](StructureDefinition-orders-funding-resolution.html), поэтому кодовая система типов оплаты UZ Core не расширяется.

Специальность кодируется в SNOMED CT, если там есть эквивалентное понятие, и локальным кодом из [OrdersServiceRequestSpecialtyCS](CodeSystem-orders-service-request-specialty-cs.html), если эквивалента в SNOMED CT нет, а есть только более широкое, более узкое или связанное понятие (например, фтизиатрия или гемодиализ). [OrdersServiceRequestSpecialtyToSNOMEDCM](ConceptMap-orders-service-request-specialty-to-snomed-cm.html) сопоставляет каждый локальный код специальности с SNOMED CT, поэтому эквивалентные передаются кодами SNOMED CT.

### Отслеживание этапов согласования (Task) {#tracking-approval}

Каждый этап цепочки согласования - отдельный Task. Каждый Task ссылается на согласуемое направление через `basedOn` и `focus`, а на этап, передавший ему направление, - через `partOf`. Этап определяется `code`, его результат - `businessStatus`, а причина возврата или отказа - `statusReason`.

Профиль: [OrdersReferralApprovalTask](StructureDefinition-orders-referral-approval-task.html)

Пример: [example-orders-task-specialist-returned](Task-example-orders-task-specialist-returned.html)

| Записываемая информация | Справочник | Пример кода | Где хранится |
| :--- | :--- | :--- | :--- |
| Идентификатор задачи | - | при наличии обязательны и `system`, и `value` | `identifier` |
| Этап согласования | [TaskCodesVS](https://dhp.uz/fhir/core/ValueSet-task-codes-vs.html) | `task-codes-cs#approve-specialist` (Утверждение узкого специалиста) | `code` |
| Согласуемое направление | - | ссылка на [OrdersServiceRequest](#making-a-referral) | `basedOn` и `focus` (оба обязательны, одно и то же направление) |
| Этап, передавший направление | - | ссылка на [OrdersReferralApprovalTask](#tracking-approval) | `partOf` |
| Статус | [TaskStatusVS](https://dhp.uz/fhir/core/ValueSet-task-status-vs.html) | `completed` | `status` |
| Бизнес-статус | [OrdersTaskBusinessStatusVS](ValueSet-orders-task-business-status-vs.html) | `orders-task-business-status-cs#bstatus-0001-00001` (Возвращено на доработку) | `businessStatus` |
| Причина статуса | [OrdersTaskStatusReasonVS](ValueSet-orders-task-status-reason-vs.html) | `orders-task-status-reason-cs#reason-0001-00005` (Требуются дополнительные обследования) | `statusReason` |
| Комментарий | - | `Buyrak va siydik yo'llarining UTT natijasi biriktirilmagan` | `note.text` |
| Намерение | [TaskIntentVS](https://dhp.uz/fhir/core/ValueSet-task-intent-vs.html) | `order` | `intent` |
| Пациент | - | ссылка на [Patient](#supporting-resources) | `for` |
| Ответственная организация | - | ссылка на [Organization](#supporting-resources) (или PractitionerRole) | `owner` |
| Врач, выполнивший этап | - | ссылка на [PractitionerRole](#supporting-resources) | `performer.actor` |
| Запрашивающая организация | - | ссылка на [Organization](#supporting-resources) | `requester` |
| Организация, которой поручен этап | - | ссылка на [Organization](#supporting-resources) | `requestedPerformer` |
| Срок | - | с `2026-03-05T14:00:00+05:00` по `2026-03-07T18:00:00+05:00` | `requestedPeriod` |
| Фактическое выполнение | - | с `2026-03-06T10:15:00+05:00` по `2026-03-06T11:00:00+05:00` | `executionPeriod` |
| Дата создания | - | `2026-03-05T14:00:00+05:00` | `authoredOn` |

Профиль наследуется от FHIR Task, а не от задачи согласования направления UZ Core, потому что UZ Core привязывает `businessStatus` к обязательному справочнику без этапов Orders. Он сохраняет коды задач, статус, намерение и ограничения ссылок UZ Core и привязывает `businessStatus` к бизнес-статусам UZ Core вместе с кодами Orders. Если Task остаётся незавершённым после `requestedPeriod.end`, укажите в `businessStatus` код `task-business-status-cs#overdue` (Просрочен); при его отсутствии профиль выдаёт предупреждение.

#### Этапы согласования {#approval-steps}

Примеры проводят одно направление через все этапы. Каждый этап завершается бизнес-статусом, который передаёт направление на следующий:

| Этап | `code` | `businessStatus` по завершении этапа | Пример |
| :--- | :--- | :--- | :--- |
| Семейный врач согласует | `approve-family-doctor` | `task-business-status-cs#confirmed` (Подтвержден) | [example-orders-task-family-doctor](Task-example-orders-task-family-doctor.html) |
| Специалист возвращает направление | `approve-specialist` | `bstatus-0001-00001` (Возвращено на доработку), со `statusReason` | [example-orders-task-specialist-returned](Task-example-orders-task-specialist-returned.html) |
| Специалист согласует исправленное направление | `approve-specialist` | `bstatus-0001-00002` (Запрос направлен в обл. комиссию) | [example-orders-task-specialist](Task-example-orders-task-specialist.html) |
| Областная комиссия согласует | `approve-regional-commission` | `bstatus-0001-00003` (Запрос направлен в респ. комиссию) | [example-orders-task-regional-commission](Task-example-orders-task-regional-commission.html) |
| Республиканская комиссия согласует | `approve-national-commission` | `bstatus-0001-00004` (Ожидание выбора мед. учреждения) | [example-orders-task-national-commission](Task-example-orders-task-national-commission.html) |
| Принимающая клиника госпитализирует и выписывает | `approve-hospitalization` | от `bstatus-0001-00005` до `bstatus-0001-00007` в процессе, затем `bstatus-0001-00009` (Выписан) или `bstatus-0001-00008` (Отказ от лечения) | [example-orders-task-hospitalization](Task-example-orders-task-hospitalization.html) |

Причины статуса от `reason-0001-00001` до `reason-0001-00006` объясняют, почему направление возвращено на доработку; от `reason-0001-00007` до `reason-0001-00011` - почему пациент отказывается от лечения или не может его получить.

### Запись льготы (Observation) {#recording-the-benefit}

Льгота, дающая пациенту право на лечение за счёт государства, записывается как социально-экономическое наблюдение UZ Core, на которое ссылается `supportingInfo` направления.

Профиль: [UZCoreSocioeconomicObservation](https://dhp.uz/fhir/core/StructureDefinition-uz-core-socioeconomic-observation.html)

Пример: [example-orders-nodira-benefits](Observation-example-orders-nodira-benefits.html)

| Записываемая информация | Справочник | Пример кода | Где хранится |
| :--- | :--- | :--- | :--- |
| Код наблюдения | [SocioeconomicObservationCodesVS](https://dhp.uz/fhir/core/ValueSet-socioeconomic-observation-codes-vs.html) | `SNOMED CT#1303306008` (Eligible for benefit) | `code` |
| Льгота | [BenefitsVS](https://dhp.uz/fhir/core/ValueSet-benefits-vs.html) | `benefits-cs#regis0004.00009` (Лица из малообеспеченных семей, установленных посредством информационной системы "Единый реестр социальной защиты") | `valueCodeableConcept` |
| Дата записи | - | `2026-03-05` | `effectiveDateTime` |
| Пациент | - | ссылка на [Patient](#supporting-resources) | `subject` |

### Составление выписного эпикриза (Composition) {#discharge-summary}

При выписке пациента принимающая клиника составляет выписной эпикриз как Composition UZ Core. Его разделы кодируются LOINC, если там есть эквивалент, и локальными кодами в остальных случаях.

Профиль: [UZCoreComposition](https://dhp.uz/fhir/core/StructureDefinition-uz-core-composition.html)

Пример: [example-orders-discharge-summary](Composition-example-orders-discharge-summary.html)

| Записываемая информация | Справочник | Пример кода | Где хранится |
| :--- | :--- | :--- | :--- |
| Тип документа | [CompositionTypeVS](https://dhp.uz/fhir/core/ValueSet-composition-type-vs.html) | `composition-type-cs#emdoc-0010-0106` (Выписка из медицинской карты пациента) и `LOINC#18842-5` (Discharge summary) | `type` |
| Статус | [CompositionStatusVS](https://dhp.uz/fhir/core/ValueSet-composition-status-vs.html) | `final` | `status` |
| Заголовок | - | `Chiqish epikrizi` | `title` |
| Дата | - | `2026-03-24T12:00:00+05:00` | `date` |
| Автор | - | ссылка на [PractitionerRole](#supporting-resources) | `author` |
| Пациент | - | ссылка на [Patient](#supporting-resources) | `subject` |
| Раздел | [OrdersDischargeSummarySectionVS](ValueSet-orders-discharge-summary-section-vs.html) | `LOINC#10154-3` (Chief complaint Narrative - Reported), `orders-discharge-summary-section-cs#epicris-0001-00002` (Анамнез жизни (Anamnesis vitae)) | `section.code` |
| Текст раздела | - | нарратив | `section.text` |

UZ Core задает для `section.code` только примерную привязку, поэтому OrdersDischargeSummarySectionVS перечисляет ожидаемые разделы, но не проверяется.

### Вспомогательные ресурсы {#supporting-resources}

На эти ресурсы ссылаются приведённые выше записи.

| Ресурс | Как указывается | Пример | Роль |
| :--- | :--- | :--- | :--- |
| Patient | [UZCorePatient](https://dhp.uz/fhir/core/StructureDefinition-uz-core-patient.html) | [example-orders-patient](Patient-example-orders-patient.html) | Направляемый на лечение пациент (`subject`, `for`) |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/StructureDefinition-uz-core-organization.html) | [example-orders-clinic](Organization-example-orders-clinic.html) | Направившая поликлиника (`requester` в каждом Task, `owner` этапа семейного врача) |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/StructureDefinition-uz-core-organization.html) | [example-orders-hospital](Organization-example-orders-hospital.html) | Принимающая больница (`owner` и `requestedPerformer` этапов специалиста и госпитализации) |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/StructureDefinition-uz-core-organization.html) | [example-orders-regional-commission](Organization-example-orders-regional-commission.html) | Областная комиссия (`owner` и `requestedPerformer` своего этапа) |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/StructureDefinition-uz-core-organization.html) | [example-orders-national-commission](Organization-example-orders-national-commission.html) | Республиканская комиссия (`owner` и `requestedPerformer` своего этапа) |
| HealthcareService | [UZCoreHealthcareService](https://dhp.uz/fhir/core/StructureDefinition-uz-core-healthcareservice.html) | [example-orders-urology-service](HealthcareService-example-orders-urology-service.html) | Служба, в которую направлен пациент (`performer`) |
| PractitionerRole | [UZCorePractitionerRole](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner-role.html) | [example-orders-family-doctor-role](PractitionerRole-example-orders-family-doctor-role.html) | Направивший семейный врач (`requester` в направлении) |
| PractitionerRole | [UZCorePractitionerRole](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner-role.html) | [example-orders-specialist-role](PractitionerRole-example-orders-specialist-role.html) | Уролог принимающей больницы (`performer.actor`, `author`) |
| Practitioner | [UZCorePractitioner](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner.html) | [example-orders-practitioner](Practitioner-example-orders-practitioner.html) | Семейный врач (`practitioner` роли семейного врача) |
| Practitioner | [UZCorePractitioner](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner.html) | [example-orders-urologist](Practitioner-example-orders-urologist.html) | Уролог (`practitioner` роли специалиста) |
