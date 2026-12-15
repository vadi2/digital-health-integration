<style>
/* Even, full-width mapping tables (sections vary in column count). */
.col-12 table { table-layout: fixed; width: 100%; }
.col-12 th, .col-12 td { overflow-wrap: anywhere; word-break: break-word; vertical-align: top; }
</style>

> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

На этой странице описано, как электронные рецепты DMED, отпуск по ним и введение лекарств представляются в виде ресурсов FHIR.

### Обзор {#overview}

Prescription охватывает обычные и реимбурсируемые рецепты, выписанные в DMED, согласование реимбурсируемых рецептов проверяющим, отпуск в аптеке и введение лекарств медицинским персоналом в ходе курса лечения. Реимбурсируемые рецепты покрываются программой Государственного фонда медицинского страхования, которая определяет допустимые диагнозы, лекарства, ограничения количества и длительности. Процесс ведёт DMED и отправляет каждый ресурс в DHP после подписания; данные добавляются в виде отдельных, атомарных FHIR-ресурсов. Ресурсы соответствуют профилям Prescription, ссылки на которые приведены в каждом разделе, а в остальных случаях - профилям [UZ Core](https://dhp.uz/fhir/core/en/artifacts.html).

Там, где существует стандартное понятие, оно используется напрямую: кодовая система МНН UZ Core, а при её отсутствии WHO ATC, для лекарства, SNOMED CT для путей введения и причин отмены, МКБ-10 для диагноза и UCUM для длительности. DMED использует собственные коды для типов и статусов рецептов, путей введения, лекарственных форм, МНН, времени приёма, периодов частоты и причин отмены; DMED отправляет их как есть, а [ConceptMap](#terminology) переводят их в стандартные коды. Ошибки, специфичные для Prescription, используют локальные коды с узбекскими, русскими и английскими обозначениями. В каждом разделе ниже приведены управляющий профиль, конкретный пример ресурса и таблица со справочником и примером кода для каждого поля, содержащего код.

Типичная запись связывает воедино: [рецепт](#writing-a-prescription) и назначенное в нём [лекарство](#choosing-the-medicine), [подпись](#signing-the-prescription) рецепта, по одному [отпуску](#dispensing-the-medicine) на каждую выдачу в аптеке с его [суммой продажи](#recording-the-sale-amount), а также, независимо от рецептов, [введения](#administering-the-medicine) в ходе курса лечения. Все ресурсы указывают одного и того же [пациента](#supporting-resources).

<div>{% include prescription-model-ru.svg %}</div><br clear="all"/>

### Выписка рецепта (MedicationRequest) {#writing-a-prescription}

Один MedicationRequest - одно назначенное лекарство. DMED отправляет его после подписания врачом; неподписанный рецепт не отправляется, поэтому `draft` не используется. Обычный рецепт (префикс номера `A`) доступен аптекам после подписания; реимбурсируемый рецепт (префикс `R`) скрыт от аптек до утверждения проверяющим.

Профиль: [PrescriptionMedicationRequest](StructureDefinition-prescription-medicationrequest.html)

Пример: [example-ordinary-prescription](MedicationRequest-example-ordinary-prescription.html), [example-reimbursement-prescription](MedicationRequest-example-reimbursement-prescription.html)

| Записываемая информация | Справочник | Пример кода | Где хранится |
| :--- | :--- | :--- | :--- |
| Номер рецепта | - | `A00012076` (обязательно) | `identifier[dmedPrescription]` |
| UUID рецепта | - | `8fe0325e-79bb-4f0c-9e8a-3f47523578d1` | `identifier[dmedPrescriptionUUID]` |
| Статус | [MedicationRequestStatusVS](https://dhp.uz/fhir/core/ValueSet-medicationrequest-status-vs.html) | `active` | `status` |
| Причина статуса | [MedicationRequestStatusReasonVS](https://dhp.uz/fhir/core/ValueSet-medicationrequest-status-reason-vs.html) | `SNOMED CT#438833006` (Применение лекарственного средства противопоказано), из [example-prescription-cancelled](MedicationRequest-example-prescription-cancelled.html) | `statusReason` |
| Статус изменён | - | `2026-09-18T09:10:00+05:00` | `statusChanged` |
| Намерение | [MedicationRequestIntentVS](https://dhp.uz/fhir/core/ValueSet-medicationrequest-intent-vs.html) | `order` (фиксировано) | `intent` |
| Условия оказания помощи | [MedicationRequestAdminLocationVS](https://dhp.uz/fhir/core/ValueSet-medicationrequest-admin-location-vs.html) | `medicationrequest-admin-location#outpatient` (Амбулатория) (обязательно) | `category` |
| Реимбурсация | - | `medication-request-order-type-cs#rembr-0001-00001` (Заказ Реимбурсационный), из [example-reimbursement-prescription](MedicationRequest-example-reimbursement-prescription.html) | `category` |
| Лекарство | - | ссылка на [Medication](#choosing-the-medicine) | `medication.reference` |
| Пациент | - | ссылка на [Patient](#supporting-resources) | `subject` |
| Приём | - | ссылка на [Encounter](#supporting-resources) | `encounter` |
| Дата выписки | - | `2026-09-17T09:00:00+05:00` | `authoredOn` |
| Выписавший врач | - | ссылка на [PractitionerRole](#supporting-resources) | `requester` |
| Диагноз | [ConditionCodeVS](https://dhp.uz/fhir/core/ValueSet-condition-code-vs.html) | `ICD-10#M17.9` (Гонартроз неуточнённый) и ссылка на [Condition](#supporting-resources) | `reason` |
| Лицо, получающее лекарство | - | ссылка на RelatedPerson или PractitionerRole | `extension[trustee]` |
| Даты курса | - | с `2026-09-17` по `2026-10-16` | `effectiveDosePeriod` |
| Приёмов за период | - | `3` за `1` | `dosageInstruction.timing.repeat.frequency`, `period` |
| Период частоты | [UnitsOfTime](https://hl7.org/fhir/R5/valueset-units-of-time.html) | `d` | `dosageInstruction.timing.repeat.periodUnit` |
| Длительность курса | - | `30` `d` (UCUM) | `dosageInstruction.timing.repeat.boundsDuration` |
| Время приёма | [EventTimingVS](https://dhp.uz/fhir/core/ValueSet-event-timing-vs.html) | - | `dosageInstruction.timing.repeat.when` |
| Путь введения | [RouteCodeVS](https://dhp.uz/fhir/core/ValueSet-route-code-vs.html) | `SNOMED CT#26643006` (Глотание, оральный) | `dosageInstruction.route` |
| Способ | [DMEDPrescriptionRouteVS](ValueSet-dmed-prescription-route-vs.html) | - | `dosageInstruction.method` |
| Доза | [MedicationTotalVolumeUnitsVS](https://dhp.uz/fhir/core/ValueSet-medication-total-volume-units-vs.html) | `1` `medication-total-volume-local-units-cs#piece` (штука) | `dosageInstruction.doseAndRate.doseQuantity` |
| Инструкция для пациента | - | `Take one tablet three times a day for 30 days.` | `dosageInstruction.patientInstruction` |
| Общее количество | [MedicationTotalVolumeUnitsVS](https://dhp.uz/fhir/core/ValueSet-medication-total-volume-units-vs.html) | `90` `piece` | `dispenseRequest.quantity` |
| Длительность обеспечения | - | `30` `d` (UCUM, не более 90 дней) | `dispenseRequest.expectedSupplyDuration` |
| Срок действия | - | с `2026-09-17` по `2026-12-15` | `dispenseRequest.validityPeriod` |
| Решение о реимбурсации | - | ссылка на ClaimResponse | `insurance` |

Реимбурсируемый рецепт должен содержать `reason`. Длительность обеспечения любого рецепта не превышает 90 дней, а длительность курса (`boundsDuration`) и даты курса (`effectiveDosePeriod`) хранятся отдельно от срока действия рецепта (`dispenseRequest.validityPeriod`). Доза и количества указываются в единице UZ Core "штука"; коды упаковок не являются количествами.

Путь введения берётся из ConceptMap [путей введения DMED](ConceptMap-dmed-prescription-route-to-fhir-route.html). Пять путей DMED называют способ, а не путь введения, например Инстилляция или Капельно; для них `route` не заполняется, а код DMED передаётся в `method`. Каждая инструкция по дозированию содержит либо путь, либо способ. Время приёма берётся из ConceptMap [времени приёма DMED](ConceptMap-dmed-prescription-receive-mode-to-event-timing.html) и не заполняется, если пациент может принимать лекарство в любое время.

Расширение trustee - это [trustee](https://dhp.uz/fhir/core/StructureDefinition-trustee.html) UZ Core. Родственник - это RelatedPerson UZ Core; патронажная медсестра - PractitionerRole UZ Core. Защитный код, который DMED выдаёт пациенту, никогда не передаётся в DHP.

Продление рецепта создаёт новый рецепт с новым номером. DMED не хранит связь с предыдущим рецептом, поэтому `priorPrescription` и `basedOn` не заполняются, как в [example-prescription-renewed](MedicationRequest-example-prescription-renewed.html).

Интеграция Prescription - единственный источник записи MedicationRequest. Интеграция Reimbursement создаёт Claim для реимбурсируемого рецепта после его подписания и фиксирует решение в ClaimResponse; затем Prescription добавляет ClaimResponse в `insurance`. `validityPeriod` рецепта остаётся сроком действия DMED, окно финансирования - это `ClaimResponse.preAuthPeriod`, а отказ в финансировании не меняет статус рецепта.

#### Статусы рецепта {#prescription-statuses}

DMED хранит состояния рецепта, согласования и отпуска в одном статусе. ConceptMap [статусов рецепта DMED](ConceptMap-dmed-prescription-status-to-medication-request-status.html) задаёт статус MedicationRequest для каждого из них:

| Статус DMED | `status` | Пример |
| :--- | :--- | :--- |
| Не подписан | не отправляется | - |
| Не выдан | `active` | [example-ordinary-prescription](MedicationRequest-example-ordinary-prescription.html) |
| Ожидает подтверждения | `active` | [example-reimbursement-prescription](MedicationRequest-example-reimbursement-prescription.html) |
| Требует доработки | `on-hold`, комментарий проверяющего в `statusReason.text` | [example-prescription-on-hold](MedicationRequest-example-prescription-on-hold.html) |
| Утверждён | `active` | - |
| Частично выдан | `active` | - |
| Выдан | `completed` | - |
| Истёк | `ended` | - |
| Отменён | `cancelled`, причина в `statusReason`; `ended`, если DMED отменил его по истечении срока | [example-prescription-cancelled](MedicationRequest-example-prescription-cancelled.html) |

ConceptMap [причин отмены DMED](ConceptMap-dmed-prescription-cancellation-reason-to-status-reason.html) задаёт причину в SNOMED CT; фармацевт, отклоняющий рецепт, указывает причину только текстом. Последующее изменение подписанного рецепта сохраняет тот же номер и является новой версией того же ресурса.

### Выбор лекарства (Medication) {#choosing-the-medicine}

Лекарство рецепта - это продукт из реестра Фармацевтического комитета, выбранный в DMED. Отпуск ссылается на отдельный Medication выданной партии, общий для всех отпусков этой партии, а введение - на позицию склада отделения, из которой оно взято.

Профиль: [PrescriptionMedication](StructureDefinition-prescription-medication.html)

Пример: [example-prescription-medication](Medication-example-prescription-medication.html)

| Записываемая информация | Справочник | Пример кода | Где хранится |
| :--- | :--- | :--- | :--- |
| Торговое наименование DMED | - | `48210` | `identifier[dmedMedication]` |
| Группа упаковок реестра | - | `102345` | `identifier[uzpharmBoxGroupID]` |
| GTIN | - | `09506000134352`, из [example-prescription-medication-batch](Medication-example-prescription-medication-batch.html) | `identifier[globalTradeItemID]` |
| Позиция склада отделения | - | `222`, из [example-prescription-course-medication](Medication-example-prescription-course-medication.html) | `identifier` с системой `https://dhp.uz/fhir/core/sid/prd/uz/dmed-treatment-item` |
| Лекарство | [MedicationClassificationVS](https://dhp.uz/fhir/core/ValueSet-medication-classification-vs.html) | `inn-medication-name-cs#005325` (парацетамол) (обязательно) | `code` |
| Статус | [MedicationStatusVS](https://dhp.uz/fhir/core/ValueSet-medication-status-vs.html) | `active` (обязательно) | `status` |
| Лекарственная форма | [MedicationDoseFormVS](https://dhp.uz/fhir/core/ValueSet-medication-doseform-vs.html) | `medication-doseform-cs#TAB101` (таблетки) (обязательно) | `doseForm` |
| Номер партии | - | `PCM-0926`, из [example-prescription-medication-batch](Medication-example-prescription-medication-batch.html) | `batch.lotNumber` |
| Срок годности | - | `2028-08-31` | `batch.expirationDate` |

`code` - это код МНН UZ Core или код WHO ATC, если в UZ Core нет МНН для этого лекарства, как его задаёт ConceptMap [МНН DMED](ConceptMap-dmed-prescription-inn-to-medication-classification-cm.html). Комбинированный продукт получает свой код ATC в `code`, а каждый компонент - собственный МНН в `ingredient.item`. Лекарственная форма берётся из ConceptMap [лекарственных форм DMED](ConceptMap-dmed-prescription-dose-form-to-medication-doseform-cm.html).

### Подписание рецепта (Provenance) {#signing-the-prescription}

Provenance фиксирует подпись врача под версией рецепта. Он отправляется вместе с рецептом при подписании и повторно при подписании после изменения; изменения статуса и согласования фиксируются в AuditEvent.

Профиль: [PrescriptionProvenance](StructureDefinition-prescription-provenance.html)

Пример: [example-prescription-signature](Provenance-example-prescription-signature.html)

| Записываемая информация | Справочник | Пример кода | Где хранится |
| :--- | :--- | :--- | :--- |
| Подписанный рецепт | - | ссылка на [MedicationRequest](#writing-a-prescription) | `target` |
| Действие | [ProvenanceActivityTypesVS](https://dhp.uz/fhir/core/ValueSet-provenance-activity-types-vs.html) | `v3-DocumentCompletion#LA` (юридическое заверение) | `activity` |
| Время подписи | - | `2026-09-17T09:01:00+05:00` | `occurredDateTime` |
| Зарегистрировано | - | `2026-09-17T09:01:05+05:00` | `recorded` |
| Пациент | - | ссылка на [Patient](#supporting-resources) | `patient` |
| Подписавший врач | - | `provenance-participant-type#author` (Автор) и ссылка на [PractitionerRole](#supporting-resources) | `agent.type`, `agent.who` |
| Подпись | - | `urn:iso-astm:E1762-95:2013#1.2.840.10065.1.12.1.1` (Author's Signature), `application/jose` | `signature` |

Профиль основан на базовом Provenance, а не на Provenance UZ Core, поскольку Provenance UZ Core пока не допускает MedicationRequest в `target`. Привязка действия UZ Core сохранена. Подпись относится к одной версии рецепта; последующее изменение подписывается снова новым Provenance.

### Отпуск лекарства (MedicationDispense) {#dispensing-the-medicine}

Каждая выдача в аптеке - один MedicationDispense. Обычный рецепт может отпускаться частями с округлением вверх до целых упаковок; реимбурсируемый рецепт отпускается полностью, целыми упаковками.

Профиль: [PrescriptionMedicationDispense](StructureDefinition-prescription-medicationdispense.html)

Пример: [example-prescription-dispense](MedicationDispense-example-prescription-dispense.html)

| Записываемая информация | Справочник | Пример кода | Где хранится |
| :--- | :--- | :--- | :--- |
| Идентификатор отпуска | - | `DISP-A00012076-01` (обязательно) | `identifier[dmedDispense]` |
| Коды маркировки упаковок | - | `010950600013435221DEMO-PACK-001` | `identifier[markingID]` |
| Статус | [MedicationDispenseStatusVS](https://dhp.uz/fhir/core/ValueSet-medicationdispense-status-vs.html) | `completed` | `status` |
| Причина невыдачи | [MedicationDispenseStatusReasonVS](https://dhp.uz/fhir/core/ValueSet-medicationdispense-status-reason-vs.html) | `medicationdispense-status-reason#frr04` (Продукт недоступен), из [example-prescription-dispense-declined](MedicationDispense-example-prescription-dispense-declined.html) | `notPerformedReason` |
| Условия оказания помощи | [MedicationDispenseAdminLocationVS](https://dhp.uz/fhir/core/ValueSet-medicationdispense-admin-location-vs.html) | `medicationdispense-admin-location#outpatient` (Амбулаторный) | `category` |
| Выданное лекарство | - | ссылка на [Medication](#choosing-the-medicine) партии | `medication.reference` |
| Пациент | - | ссылка на [Patient](#supporting-resources) | `subject` |
| Фармацевт | - | ссылка на [PractitionerRole](#supporting-resources) | `performer.actor` |
| Рецепт | - | ссылка на [MedicationRequest](#writing-a-prescription) (обязательно) | `authorizingPrescription` |
| Количество | [MedicationTotalVolumeUnitsVS](https://dhp.uz/fhir/core/ValueSet-medication-total-volume-units-vs.html) | `80` `piece` | `quantity` |
| Зарегистрировано | - | `2026-09-18T10:40:00+05:00` | `recorded` |
| Выдано | - | `2026-09-18T10:40:00+05:00` | `whenHandedOver` |
| Получатель | - | ссылка на [Patient](#supporting-resources) или доверенное лицо | `receiver` |

Завершённый отпуск содержит количество, время выдачи и получателя; отклонённый - причину и не содержит выдачи. Событие идентифицирует только идентификатор отпуска: коды упаковок и номер партии нельзя использовать для обновления или дедупликации отпусков. Для отпусков, оформленных в веб-интерфейсе DMED, коды упаковок могут быть неполными, поэтому отпуск не отклоняется из-за отсутствия кодов и количество не выводится из них. Ошибочно зарегистрированный отпуск переводится в `entered-in-error` вместе с его ChargeItem, история сохраняется.

### Запись суммы продажи (ChargeItem) {#recording-the-sale-amount}

Полная сумма продажи по отпуску - это ChargeItem UZ Core с тем же идентификатором. Она отделена от льготы по реимбурсации, которую интеграция Reimbursement фиксирует в ClaimResponse.

Профиль: [UZCoreChargeItem](https://dhp.uz/fhir/core/StructureDefinition-uz-core-chargeitem.html)

Пример: [example-prescription-dispense-charge](ChargeItem-example-prescription-dispense-charge.html)

| Записываемая информация | Справочник | Пример кода | Где хранится |
| :--- | :--- | :--- | :--- |
| Идентификатор отпуска | - | `DISP-A00012076-01` | `identifier` |
| Статус | [ChargeItemStatusVS](https://dhp.uz/fhir/core/ValueSet-chargeitem-status-vs.html) | `billable` | `status` |
| Начисление | - | `SNOMED CT#373784005` (Выдача лекарств) | `code` |
| Пациент | - | ссылка на [Patient](#supporting-resources) | `subject` |
| Отпуск | - | ссылка на [MedicationDispense](#dispensing-the-medicine) | `service` |
| Сумма продажи | - | `base`, `32000` UZS | `totalPriceComponent` |

### Введение лекарства (MedicationAdministration) {#administering-the-medicine}

MedicationAdministration фиксирует дозу, введённую медсестрой или другим сотрудником в ходе курса лечения DMED в поликлинике или стационаре. Он не зависит от электронных рецептов, поэтому `request` не используется. Самостоятельный приём дома не регистрируется.

Профиль: [PrescriptionMedicationAdministration](StructureDefinition-prescription-medicationadministration.html)

Пример: [example-prescription-administration](MedicationAdministration-example-prescription-administration.html)

| Записываемая информация | Справочник | Пример кода | Где хранится |
| :--- | :--- | :--- | :--- |
| Идентификатор введения | - | `ADM-30814-01` (обязательно) | `identifier[dmedAdministration]` |
| Курс лечения | - | `30814` (обязательно) | `identifier[treatmentCourse]` |
| Назначение курса | - | `30814-1` (обязательно) | `identifier[treatmentCourseOrder]` |
| Статус | [MedicationAdministrationStatusVS](https://dhp.uz/fhir/core/ValueSet-medicationadministration-status-vs.html) | `completed` | `status` |
| Причина невведения | [MedicationAdministrationStatusReasonVS](https://dhp.uz/fhir/core/ValueSet-medicationadministration-status-reason-vs.html) | текст `Пациент отказался от процедуры`, из [example-prescription-administration-not-done](MedicationAdministration-example-prescription-administration-not-done.html) | `statusReason` |
| Лекарство | [MedicationClassificationVS](https://dhp.uz/fhir/core/ValueSet-medication-classification-vs.html) | `inn-medication-name-cs#005325` (парацетамол) и ссылка на [Medication](#choosing-the-medicine) | `medication` |
| Курс лечения | - | ссылка на [CarePlan](#supporting-resources) | `basedOn` |
| Пациент | - | ссылка на [Patient](#supporting-resources) | `subject` |
| Приём | - | ссылка на [Encounter](#supporting-resources) | `encounter` |
| Время введения | - | `2026-09-18T08:00:00+05:00` (обязательно) | `occurenceDateTime` |
| Зарегистрировано | - | `2026-09-18T08:01:00+05:00` | `recorded` |
| Медсестра | - | ссылка на [PractitionerRole](#supporting-resources) | `performer.actor` |
| Путь введения | [RouteCodeVS](https://dhp.uz/fhir/core/ValueSet-route-code-vs.html) | `SNOMED CT#26643006` (Глотание, оральный) | `dosage.route` |
| Способ | [DMEDAdministrationMethodVS](ValueSet-dmed-administration-method-vs.html) | - | `dosage.method` |
| Доза | [MedicationTotalVolumeUnitsVS](https://dhp.uz/fhir/core/ValueSet-medication-total-volume-units-vs.html) | `1` `piece` | `dosage.dose` |

`basedOn` и `encounter` заполняются, когда в DHP есть CarePlan курса и Encounter приёма, что верно для курсов, начатых на амбулаторном приёме; идентификаторы курса передаются всегда. `dosage.method` содержит код способа введения DMED, а `dosage.route` - путь, который задаёт для него ConceptMap [способов введения DMED](ConceptMap-dmed-administration-method-to-fhir-route.html); для двух способов без пути передаётся только `dosage.method`. `occurenceDateTime` - написание элемента в R5.

### Отправка данных (Bundle) {#sending-the-data}

Рецепт отправляется транзакционным Bundle вместе с Medication и Provenance, а отпуск - с Medication партии и ChargeItem, чтобы каждый сохранялся атомарно. Каждая запись использует условное создание по идентификатору, поэтому повторная доставка не создаёт дубликатов; обновления учитывают версию.

Пример: [example-prescription-transaction](Bundle-example-prescription-transaction.html), [example-prescription-dispense-transaction](Bundle-example-prescription-dispense-transaction.html)

Успешная транзакция возвращает Bundle transaction-response, как в [example-prescription-transaction-response](Bundle-example-prescription-transaction-response.html). Неуспешная возвращает OperationOutcome, как в [example-prescription-operation-outcome](OperationOutcome-example-prescription-operation-outcome.html), где `issue.details` содержит код из [PrescriptionErrorVS](ValueSet-prescription-error-vs.html), `issue.code` - тип проблемы FHIR, а `issue.expression` - FHIRPath ошибочного поля. Код DMED, для которого ещё нет сопоставления, отклоняется с `terminology-crosswalk-not-found`; его отображаемый текст никогда не используется вместо кода.

### Терминология {#terminology}

Эти ConceptMap переводят коды DMED. Публикуются только сопоставления без сомнений; код без сопоставления отклоняется, пока его не проверят и не добавят.

| Код DMED | ConceptMap | Цель | Сопоставлено |
| :--- | :--- | :--- | :--- |
| Тип рецепта | [Тип рецепта DMED](ConceptMap-dmed-prescription-type-to-medication-request-category.html) | `outpatient` и реимбурсируемый заказ UZ Core | 2 из 2 |
| Статус рецепта | [Статус рецепта DMED](ConceptMap-dmed-prescription-status-to-medication-request-status.html) | Статус MedicationRequest | 8 из 9; неподписанный никогда не отправляется |
| МНН | [МНН DMED](ConceptMap-dmed-prescription-inn-to-medication-classification-cm.html) | МНН UZ Core, иначе WHO ATC | 1 171 МНН и 2 616 ATC: все МНН с действующими торговыми наименованиями, кроме 8, которым не подходит ни один код ATC |
| Лекарственная форма | [Лекарственная форма DMED](ConceptMap-dmed-prescription-dose-form-to-medication-doseform-cm.html) | Лекарственная форма UZ Core | 369 из 372 |
| Путь введения | [Путь введения DMED](ConceptMap-dmed-prescription-route-to-fhir-route.html) | SNOMED CT или путь UZ Core, иначе `dosageInstruction.method` | 51 из 56; остальные 5 называют способ и передаются в `method` |
| Время приёма | [Время приёма DMED](ConceptMap-dmed-prescription-receive-mode-to-event-timing.html) | `timing.repeat.when` | 6 из 7; "в любое время" не передаёт `when` |
| Период частоты | [Период частоты DMED](ConceptMap-dmed-prescription-frequency-period-to-units-of-time.html) | `timing.repeat.periodUnit` | 4 из 4 |
| Причина отмены | [Причина отмены DMED](ConceptMap-dmed-prescription-cancellation-reason-to-status-reason.html) | SNOMED CT, иначе `statusReason.text` | 1 из 2; "другое" передаётся только текстом |
| Способ введения | [Способ введения DMED](ConceptMap-dmed-administration-method-to-fhir-route.html) | SNOMED CT или путь UZ Core, передаётся в `dosage.route` | 19 из 21 |

Сопоставление МНН берёт код МНН UZ Core, если в UZ Core есть МНН с тем же названием или реестр Фармацевтического комитета однозначно его называет, а в остальных случаях - самый частый код WHO ATC среди торговых наименований этого МНН. Сопоставления [ATC](ConceptMap-pharmcom-registry-atc-to-who-atc-cm.html), [лекарственных форм](ConceptMap-pharmcom-registry-dose-form-to-medication-doseform-cm.html) и [действующих веществ](ConceptMap-pharmcom-registry-substance-to-inn-cm.html) реестра Фармацевтического комитета переводят коды реестра тем же способом. Более старая кодовая система путей введения DMED в UZ Core использует текстовые коды и не является источником этих кодов.

### Вспомогательные ресурсы {#supporting-resources}

На эти ресурсы ссылаются записи выше.

| Ресурс | Как указывается | Пример | Роль |
| :--- | :--- | :--- | :--- |
| Patient | [UZCorePatient](https://dhp.uz/fhir/core/StructureDefinition-uz-core-patient.html) | [example-prescription-patient](Patient-example-prescription-patient.html) | Пациент, для которого лекарство (`subject`, `patient`, `receiver`) |
| Condition | [UZCoreCondition](https://dhp.uz/fhir/core/StructureDefinition-uz-core-condition.html) | [example-prescription-condition](Condition-example-prescription-condition.html) | Показание обычного рецепта (`reason`) |
| Condition | [UZCoreCondition](https://dhp.uz/fhir/core/StructureDefinition-uz-core-condition.html) | [example-reimbursement-condition](Condition-example-reimbursement-condition.html) | Диагноз, покрываемый программой реимбурсации (`reason`) |
| Encounter | [UZCoreEncounter](https://dhp.uz/fhir/core/StructureDefinition-uz-core-encounter.html) | [example-prescription-appointment](Encounter-example-prescription-appointment.html) | Приём, на котором создан рецепт или курс лечения (`encounter`) |
| CarePlan | [UZCoreCarePlan](https://dhp.uz/fhir/core/StructureDefinition-uz-core-careplan.html) | [example-prescription-treatment-course](CarePlan-example-prescription-treatment-course.html) | Курс лечения, к которому относится введение (`basedOn`) |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/StructureDefinition-uz-core-organization.html) | [example-prescription-organization](Organization-example-prescription-organization.html) | Поликлиника выписавшего врача, проверяющего и медсестры (`organization` их ролей) |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/StructureDefinition-uz-core-organization.html) | [example-prescription-pharmacy](Organization-example-prescription-pharmacy.html) | Аптека (`organization` роли фармацевта) |
| PractitionerRole | [UZCorePractitionerRole](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner-role.html) | [example-prescriber-role](PractitionerRole-example-prescriber-role.html) | Выписавший семейный врач (`requester`, `agent.who`, `signature.who`) |
| PractitionerRole | [UZCorePractitionerRole](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner-role.html) | [example-prescription-reviewer-role](PractitionerRole-example-prescription-reviewer-role.html) | Заместитель главного врача, утверждающий реимбурсируемые рецепты |
| PractitionerRole | [UZCorePractitionerRole](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner-role.html) | [example-pharmacist-role](PractitionerRole-example-pharmacist-role.html) | Фармацевт (`performer.actor` отпуска) |
| PractitionerRole | [UZCorePractitionerRole](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner-role.html) | [example-nurse-role](PractitionerRole-example-nurse-role.html) | Медсестра (`performer.actor` введения) |
| Practitioner | [UZCorePractitioner](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner.html) | [example-prescriber](Practitioner-example-prescriber.html) | Семейный врач (`practitioner` роли выписавшего врача) |
| Practitioner | [UZCorePractitioner](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner.html) | [example-prescription-reviewer](Practitioner-example-prescription-reviewer.html) | Проверяющий (`practitioner` роли проверяющего) |
| Practitioner | [UZCorePractitioner](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner.html) | [example-prescription-pharmacist](Practitioner-example-prescription-pharmacist.html) | Фармацевт (`practitioner` роли фармацевта) |
| Practitioner | [UZCorePractitioner](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner.html) | [example-prescription-nurse](Practitioner-example-prescription-nurse.html) | Медсестра (`practitioner` роли медсестры) |
