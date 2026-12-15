### В разработке

#### Добавлено

[Sanitary Laboratory Compliance Status to Observation Interpretation](ConceptMap-sanitary-lab-compliance-status-to-interpretation.html) сопоставляет статус соответствия результата показателя норме в ЛИС СЭС, закодированный в новой кодовой системе [Sanitary laboratory compliance status](CodeSystem-sanitary-lab-compliance-status-cs.html), с `Observation.component.interpretation`: N, L, H, A и IND; для неизвестного и неприменимого статуса интерпретация не передаётся.

[Sanitary Laboratory DiagnosticReport](StructureDefinition-sanitary-lab-diagnosticreport.html), [ServiceRequest](StructureDefinition-sanitary-lab-servicerequest.html), [Specimen](StructureDefinition-sanitary-lab-specimen.html) и [Result Observation](StructureDefinition-sanitary-lab-result-observation.html) передают санитарно-лабораторные исследования ЛИС СЭС проб воды, воздуха, почвы и пищевых продуктов, отобранных на объекте (Location): направление, пробы, результат пробы, где каждый показатель - component, и утверждённый протокол. ЛИС СЭС передаёт адрес объекта в `subject.display`; ссылку на Location добавляет менеджер PHR. Терминология: набор значений [Sanitary research types](ValueSet-sanitary-research-type-vs.html) из кодов SNOMED CT для пищевых продуктов, воздуха, почвы и воды с [переводами](CodeSystem-sanitary-research-type-cs.html) на узбекский и русский языки для категории вида исследования и кодовая система [Sanitary laboratory indicator](CodeSystem-sanitary-lab-indicator-cs.html) ([ValueSet](ValueSet-sanitary-lab-indicator-vs.html)) с 3 027 показателями ЛИС СЭС на узбекском, русском и английском языках для `Observation.component.code`. Отдел лаборатории в `ServiceRequest.performerType` берётся из набора значений [Sanitary laboratory departments](ValueSet-sanitary-lab-department-vs.html): категории лабораторий UZ Core и новая кодовая система [Sanitary laboratory department](CodeSystem-sanitary-lab-department-cs.html) для санитарно-гигиенической, радиологической лабораторий и лаборатории особо опасных инфекций. Тип протокола в `DiagnosticReport.code` берётся из набора значений [Sanitary laboratory report types](ValueSet-sanitary-lab-report-type-vs.html): типы протоколов UZ Core для воды, почвы и пищевых продуктов и новая кодовая система [Sanitary laboratory report type](CodeSystem-sanitary-lab-report-type-cs.html) для протокола исследования воздуха. Вид проверки в `ServiceRequest.category` и шаблон акта в `ServiceRequest.code` берутся из новых кодовых систем [Sanitary inspection type](CodeSystem-sanitary-inspection-type-cs.html) ([ValueSet](ValueSet-sanitary-inspection-type-vs.html)) и [Sanitary sampling act template](CodeSystem-sanitary-sampling-act-template-cs.html) ([ValueSet](ValueSet-sanitary-sampling-act-template-vs.html)). Каждый результат ссылается в `Observation.focus` на исследуемое вещество (UZ Core Substance). Примеры: [протокол исследования питьевой воды](DiagnosticReport-example-sanitary-lab-diagnosticreport.html) с остаточным хлором ниже нормы и нитратами в пределах нормы и [акт отбора проб](ServiceRequest-example-sanitary-lab-servicerequest-revoked.html), отклонённый лабораторией. Номера акта, пробы, регистрации в лаборатории, результата и протокола передаются в пяти новых системах идентификаторов, например [номер акта отбора проб](NamingSystem-sanitary-sampling-act-number-system.html). Страница [Sanitary Laboratory](sanitary-laboratory.html) описывает процесс от акта отбора проб до подтверждённого протокола.

[Substance names](ValueSet-substance-names-vs.html) задаёт тип пробы в `Specimen.type`. Он объединяет вещества SNOMED CT с [переводами](CodeSystem-substance-names-snomed-cs.html) на узбекский и русский языки и национальные коды [Substance name](CodeSystem-substance-names-cs.html).

### Версия 0.15.0

#### Добавлено

[Ambulance Encounter](StructureDefinition-ambulance-encounter.html) на основе [UZ Core Encounter](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-encounter.html) фиксирует вызов скорой медицинской помощи: номер карты вызова, пациента, ответственную организацию СМП, участников, повод вызова, фактический период, диагнозы, исход и место направления пациента, а также место вызова, с [примером](Encounter-example-ambulance-call-encounter.html). Страница [Ambulance](ambulance.html) сопоставляет с ним поля карты вызова. Номер карты вызова использует новую систему идентификаторов [номеров карт вызова СМП](NamingSystem-ambulance-call-card-number-system.html) `https://dhp.uz/fhir/core/sid/doc/uz/ambulance-call-card`.

[Procedure priority](ValueSet-procedure-priority-vs.html) - новый набор значений: он отмечает основную операцию кодом `1` (основное вмешательство), а сопутствующие - кодом `2` (сопутствующее вмешательство) таблицы HL7 v2 0418, с русскими и узбекскими названиями в [дополнении](CodeSystem-procedure-priority-cs.html). В [Surgical procedure](StructureDefinition-form-066-surgical-procedure.html) для него добавлен необязательный срез `category[priority]`, который заполняет маппинг [Формы 066](form-066-mapping.html).

Добавлены [исходные коды оснований лечения DMED](CodeSystem-dmed-orders-service-request-basis-cs.html), их [набор значений](ValueSet-dmed-orders-service-request-basis-vs.html) и [ConceptMap](ConceptMap-dmed-orders-service-request-basis-to-dhp.html), который сопоставляет все 3411 оснований лечения DMED с эквивалентными кодами DHP.

[Интеграция рецептов](prescription.html) описывает, как DMED передаёт в DHP электронные рецепты, отпуск и введение препаратов, с пятью профилями Prescription. ConceptMap переводят тип и статус рецепта DMED, МНН, лекарственную форму, путь введения, режим приёма, период кратности и причину отмены в коды UZ Core и международные коды. Публикуются только бесспорные соответствия, поэтому значение DMED без соответствия отклоняется, пока его не проверят. Введение ссылается на позицию склада поста DMED, из которой введён препарат: это одна партия с серией и сроком годности, её идентификатор - в новой системе идентификаторов [позиции склада курса лечения DMED](NamingSystem-dmed-treatment-item-identifier-system.html). Введение ссылается на Encounter приёма, в котором создан курс, и на CarePlan курса, если они есть в DHP, и всегда передаёт id курса и назначения курса в новых системах идентификаторов [курса лечения DMED](NamingSystem-dmed-treatment-course-identifier-system.html) и [назначения курса лечения DMED](NamingSystem-dmed-treatment-course-order-identifier-system.html). Рецепт так же может ссылаться на Encounter приёма, на котором он выписан. Отпуск передаёт GTIN и коды Асл белгиси отдельными идентификаторами, ключ выдачи - только ID DMED, а отказ в отпуске передаётся со статусом `declined` и причиной. Provenance подписи может ссылаться и на UZ Core DeviceRequest - для рецепта на внутриматочную систему.

[Карта действующих веществ реестра Фармкомитета](ConceptMap-pharmcom-registry-substance-to-inn-cm.html) сопоставляет 1 426 из 1 802 [действующих веществ реестра](CodeSystem-pharmcom-registry-substance-cs.html) в препаратах с кодами МНН, включая соли и гидраты, с кодами МНН UZ Core для `Medication.ingredient`.

[Карта кодов АТХ реестра Фармкомитета](ConceptMap-pharmcom-registry-atc-to-who-atc-cm.html) сопоставляет 76 [устаревших кодов АТХ реестра](CodeSystem-pharmcom-registry-atc-cs.html), которых нет в WHO ATC 2026, с текущими кодами WHO ATC.

[Карта лекарственных форм реестра Фармкомитета](ConceptMap-pharmcom-registry-dose-form-to-medication-doseform-cm.html) сопоставляет 650 форм реестра с формами UZ Core.

[Форма 066](form-066-mapping.html) получила исходные кодовые системы DMED и ConceptMap, которые сопоставляют форму медицинской помощи, срок доставки, тип койки, состояние при выписке, тип оплаты, социальный статус, категорию льготы и устойчивость к противотуберкулёзным препаратам с кодами, которые передаёт форма.

#### Изменено

[Blood Service Operations](CodeSystem-blood-component-processing-cs.html) дополнены кодом `bcproc-0001-00005` («Направление на фракционирование») для плазмы.

[Blood ServiceRequest](StructureDefinition-blood-servicerequest.html) получил [пример направления на фракционирование](ServiceRequest-example-blood-plasma-fractionation-order.html) с единицей свежезамороженной плазмы и предприятием по фракционированию в качестве исполнителя.

[ServiceRequest treatment bases](CodeSystem-orders-service-request-basis-cs.html) приведены в соответствие со списком DHP, 188 кодов переименованы.

Примеры EpisodeOfCare диспансерного учёта и страницы [Форма 027](form-027-mapping.html), [Наркология](narcology.html), [Психиатрия](psychiatry.html) и [Гепатит](hepatitis.html) используют тип Core `chr-0130-0001` («Диспансерное наблюдение») вместо `mserv-0001-00004` («Лечебные услуги») или `mserv-0001-00001` («Профилактические услуги»).

[Причины отвода доноров](CodeSystem-donor-deferral-reason-cs.html) дополнены кодом `donrsn-0001-00042` («Отказ в приёмке пробирки»).

[Форма 003](form-003-mapping.html), [Форма 011](form-011-mapping.html) и [Форма 096](form-096-mapping.html) в примерах кодируют лекарственные средства кодами INN вместо кодов веществ SNOMED CT, как теперь рекомендует UZ Core MedicationRequest.

[Форма 096](form-096-mapping.html) и [Форма 097](form-097-mapping.html) теперь отправляются со статусом `final` после закрытия записи и `amended` при последующих редакциях, а не `preliminary` во время пребывания в стационаре. Форма 097 отправляется, когда у живорождённого ребёнка появился ПИНФЛ или он умер, а для мертворождённого - сразу после родов. Ребёнок без ПИНФЛ идентифицируется по идентификатору `MRT` (Temporary Medical Record Number). Обе формы также получили коды для интеграции с DMED: новые предлежания плода, десять анализов LOINC при поступлении, коды для полей, которые передавались без кода, и роль диагноза `discharge` («Диагноз при выписке»).

#### Несовместимые изменения

[ServiceRequest treatment bases](CodeSystem-orders-service-request-basis-cs.html) выводят из употребления 48 кодов, которых нет в списке DHP, поэтому в новых данных их использовать нельзя.

[Форма 003](form-003-mapping.html) и [Форма 027](form-027-mapping.html) теперь передают в системе `https://dhp.uz/fhir/core/sid/doc/uz/medical-record-number` идентификатор госпитализации, присвоенный информационной системой, а не номер стационарной карты, который остаётся в тексте раздела Формы 003. Формы 066, 066-1, 096 и 097 уже передают его.

[Форма 096](form-096-mapping.html) идентифицирует Patient каждого новорождённого так же, как форма 097: по ПИНФЛ вместо номера медкарты DMED, а мертворождённого или умершего до получения ПИНФЛ - по идентификатору `MRT` (Temporary Medical Record Number). Форма отправляется, когда у каждого живорождённого есть ПИНФЛ. У каждого новорождённого есть панель Observation `chr-0035-00013` («Ребёнок родился живым/мёртвым») на Patient ребёнка, в `hasMember` которой перечислены наблюдения ребёнка, например порядок рождения, пол и вид родов. Профилактика гонобленнореи теперь одно из этих наблюдений вместо Procedure. Опросники `form-096-history` и `form-096-current-pregnancy` удалены, и разделы анамнеза и текущей беременности принимают Observation вместо QuestionnaireResponse. Начало родовой деятельности (LOINC `56866-7` Onset of painful contractions) передаётся датой, а не текстом, а смерть матери - исходом госпитализации `exp` (Expired) вместо `Patient.deceased[x]`.

#### Документация

[Blood Donor Eligibility Flag](StructureDefinition-blood-donor-eligibility-flag.html): обоснование досрочного снятия отвода записывается в расширение флага [workflow-statusReason](https://hl7.org/fhir/extensions/StructureDefinition-workflow-statusReason.html), а [пример Provenance](Provenance-example-blood-donor-deferral-lifted-provenance.html) теперь является UZ Core Provenance с `activity` `amend`, поскольку UZ Core 0.15.0 допускает Flag в `target` Provenance.

В меню Documents формы названы по их заголовку, например Form 096 Maternity Medical Record вместо Form 096 Mapping.

Интеграции в меню Integrations перечислены в алфавитном порядке.

Страница [Orders](orders.html) переписана в формате остальных страниц интеграций: схема ресурсов и по одной таблице соответствия на каждый ресурс - направление, каждый этап согласования, льготу и выписной эпикриз. Пример льготы теперь - социально-экономическое наблюдение UZ Core, как и описано на странице.

### Версия 0.14.0

#### Добавлено

[Blood InventoryReport](StructureDefinition-blood-inventoryreport.html) передаёт запасы крови по месту хранения, группе крови и виду продукта как [снимок остатков](InventoryReport-example-blood-inventory-snapshot.html) или [утилизацию](InventoryReport-example-blood-inventory-disposal.html), и страница [Blood Service](blood-service.html#stock) использует его для учёта запасов. Категория каждой позиции берётся из набора значений SNOMED CT [группы крови и резус-фактора](ValueSet-blood-group-rh-vs.html) с узбекскими и русскими [переводами](CodeSystem-blood-group-rh-snomed-cs.html), а продукт - из набора видов продуктов крови UZ Core.

[Dispensary Condition](StructureDefinition-dispensary-condition.html) фиксирует диагноз, по которому пациент взят на диспансерный учёт. Значение DMED `disease_nature` передаётся в расширении HL7 `condition-diseaseCourse` для острого и подострого заболевания или в новом расширении [Dispensary Disease Episodicity](StructureDefinition-dispensary-disease-episodicity.html) для впервые выявленного в жизни или в текущем году, кодами SNOMED CT, кроме локального `chr-0128-0005` для текущего года. [ConceptMap DMED](ConceptMap-dmed-dispensary-disease-nature-to-dhp.html) даёт код для каждого значения DMED. Примеры показывают [острый инфаркт миокарда](Condition-example-dispensary-condition.html) с его [диспансерным EpisodeOfCare](EpisodeOfCare-example-dispensary-episode-of-care.html) и [гипертензию, впервые выявленную в текущем году](Condition-example-dispensary-condition-first-this-year.html).

Кодовые системы токенов DMED и [ConceptMap](form-003-mapping.html) для Формы 003 сопоставляют значения титульного листа (способ транспортировки, результат лечения, трудоспособность, причину госпитализации и обследование при поступлении) с кодами, которые передаёт документ, а группа крови, резус-фактор и тип диагноза переиспользуют карты Форм 111 и 027.

Кодовые системы токенов DMED и [ConceptMap](form-027-mapping.html) для Формы 027 сопоставляют тип диагноза, а также вид, цель и статус госпитализации. Кодовые системы [Hospitalization purpose](CodeSystem-hospitalization-purpose-cs.html) и [Hospitalization referral order parameter](CodeSystem-hospitalization-referral-order-parameter-cs.html) кодируют цели направления, которых нет в core `encounter-type-cs`, и условия лечения, а второй [пример](Bundle-example-form-027-emergency-admission.html) показывает экстренную госпитализацию без направления.

#### Изменено

[Blood Service Operations](CodeSystem-blood-component-processing-cs.html) (ранее Blood component processing operations): добавлен код контроля качества продукта крови.

[Blood ServiceRequest](StructureDefinition-blood-servicerequest.html): добавлены примеры контроля качества продукта крови в статусах active, completed и revoked и пример роли экспедитора PractitionerRole.

[Surgical procedure](StructureDefinition-form-066-surgical-procedure.html) (ранее Form 066 Surgical Procedure) больше не относится только к форме 066 и профилирует также операции в [форме 003](form-003-mapping.html). Идентификатор и канонический URL профиля не изменились.

Разделы [Формы 003](StructureDefinition-form-003-inpatient-medical-record-composition.html) и роли заключительного диагноза необязательны, поэтому документ передаёт только имеющиеся данные, как в новом [неполном примере](Bundle-example-form-003-partial-inpatient-medical-record.html). Заключение после смерти кодируется LOINC `47046-8` "Summary of death note" вместо кода протокола вскрытия, время от начала заболевания до госпитализации исключено из текущей интеграции DMED, а годовое число госпитализаций включает текущую. Encounter.identifier сохраняет номер стационарной карты в medical-record-number; номер также остаётся в тексте раздела. Encounter.length передаёт число койко-дней с округлением вверх. Рост, вес и температура без даты измерения передаются в тексте раздела, а метод анестезии - примечанием к операции, поэтому кодовая система и набор значений метода анестезии удалены. Раздел административной информации может также ссылаться на Coverage для вида оплаты, а результаты обследования при поступлении берутся из набора значений [Positive / Negative Result](ValueSet-positive-negative-result-vs.html).

Ресурсы [скрининга рака шейки матки и молочной железы](cervical-breast-cancer-screening.html) указывают программу в системе [программы здравоохранения](https://dhp.uz/fhir/core/ru/NamingSystem-uzb-health-program.html) UZ Core, поэтому система имён типа программы скрининга этого руководства удалена. URI системы `https://dhp.uz/fhir/core/sid/prg/uz/program` и значения не изменились.

Руководство зависит от [UZ Core 0.14.0](https://dhp.uz/fhir/core/changelog.html).

Страницы руководства оформлены в стиле [документации DHP для разработчиков](https://docs.dhp.uz/ru/): шрифты Onest и JetBrains Mono, зелёные цвета и логотип DHP, обновлённые шапка, меню, таблицы, примечания и блоки кода с кнопкой копирования. Меню темы в шапке переключает светлую, тёмную тему или тему как в системе.

[Форма 027](StructureDefinition-form-027-medical-record-extract-composition.html) использует `emdoc-0010-0106` для выписок и из амбулаторной, и из стационарной карты, а различает их `Encounter.class` (`AMB` или `IMP`). Фиксированный `type` больше не содержит прежнее название "Extract from inpatient medical record". Пункт 1 - это Med ID пациента, амбулаторный приём идентифицируется в новой системе [номера случая](NamingSystem-medical-case-number-system.html) вместо системы номера медицинской карты, а фоновые и конкурирующие заболевания передаются вместе с тремя печатаемыми ролями. Направление на госпитализацию передаёт присвоенный номер стационарной карты при его наличии, принимающую больницу и отделение в `performer` и условия лечения как параметр заказа.

#### Документация

[Blood Donor Eligibility Flag](StructureDefinition-blood-donor-eligibility-flag.html): описано досрочное снятие отвода - флаг переводится в `inactive`, а Provenance записывает, кто снял отвод и почему ([пример](Provenance-example-blood-donor-deferral-lifted-provenance.html)).

### Версия 0.13.1

#### Добавлено

[Orders](orders.html): добавлены профили направлений и задач согласования, терминология, основания государственного финансирования и критерии SBDL, правовые основания оплаты, примеры госпитализации и разделов выписного документа. Функциональность PR UZ Core #402 перенесена в Integrations; документация доступна на английском, русском и узбекском.

### Версия 0.13.0

#### Добавлено

[Blood Donor Eligibility Flag](StructureDefinition-blood-donor-eligibility-flag.html) на основе [UZ Core Flag](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-flag.html) фиксирует, может ли донор сдавать кровь или он временно или постоянно отведён; есть примеры [допуска](Flag-example-blood-donor-eligible.html), [временного](Flag-example-blood-donor-temporary-deferral.html) и [постоянного](Flag-example-blood-donor-permanent-deferral.html) отвода. У отвода расширение `workflow-reason` содержит причину из локальной кодовой системы [причин отвода](CodeSystem-donor-deferral-reason-cs.html) ([ValueSet](ValueSet-donor-deferral-reason-vs.html)).

[Blood Service Registration Observation](StructureDefinition-blood-service-registration-observation.html) на основе UZ Core Observation фиксирует регистрацию человека в службе крови как донора или реципиента. Оно содержит регистрационный номер, пациента, дату и время, Encounter и исполнителя. Срезы компонентов передают категорию донора, оплату и вид донации для донора и диагноз по МКБ-10 для реципиента; регистрация реципиента не может содержать компоненты донора. Примеры охватывают кадрового донора, резервного донора и реципиента, с Encounter регистрации и регистратором Practitioner для реципиента.

Сопутствующая терминология: кодовая система [типов наблюдений службы крови](CodeSystem-blood-service-observation-type-cs.html) для типов регистрации ([ValueSet](ValueSet-blood-service-registration-type-vs.html)) и кодов компонентов, набор значений [категории донора](ValueSet-donor-category-vs.html) (SNOMED CT `275561000` для кадрового донора, локальный [код](CodeSystem-donor-category-cs.html) для резервного), локальная кодовая система [оплаты донации](CodeSystem-donation-compensation-cs.html) ([ValueSet](ValueSet-donation-compensation-vs.html)), набор значений SNOMED CT [вид донации](ValueSet-donation-type-vs.html), а также [переводы](CodeSystem-blood-service-snomed-translations-cs.html) кодов SNOMED CT на узбекский и русский. Регистрационный номер использует новую систему идентификаторов [номера регистрации в службе крови](NamingSystem-blood-registration-number-system.html) `https://dhp.uz/fhir/core/sid/doc/uz/blood-registration`.

[Blood ServiceRequest](StructureDefinition-blood-servicerequest.html) оформляет отдельные исследования, панели и операции переработки; добавлены фиксированные системы номеров назначения и донации, subject Patient или Location, BloodLabCodesVS и BloodComponentProcessingCS, коды SNOMED CT для переработки и 15 примеров.

[Blood Transfusion Assessment Observation](StructureDefinition-blood-transfusion-assessment-observation.html) фиксирует пробы на совместимость по ABO, по Rh-Hr и биологическую пробу между реципиентом и одной единицей крови с результатами в SNOMED CT, а [Blood Recipient History Observation](StructureDefinition-blood-recipient-history-observation.html) - трансфузионный и акушерский анамнез реципиента, на который она опирается.

[Анкета донора](forms.html#donor-questionnaire) содержит 35 вопросов на узбекском, русском и английском языках, [заполненный пример ответа](QuestionnaireResponse-example-donor-questionnaire-response.html) с пациентом и [шаг на странице Blood Service](blood-service.html#interviewing) о том, какие ответы могут привести к отводу. Используется кодовая система причин отвода из спецификации службы крови. Контекст программы группирует анкету на странице опросников.

[Поиск](search.html), который открывается из нового поля в шапке страницы, находит ресурсы по заголовку, имени, URL или описанию, а также коды, термины и сопоставления в системах кодов, наборах значений и ConceptMap на английском, русском и узбекском языках. Результаты можно отфильтровать по типу ресурса.

Страница [Blood Service](blood-service.html) описывает работу службы крови, от регистрации и обследования донора до забора, компонентов, запасов, поставки и трансфузии, через профили UZ Core и [Blood Service Registration Observation](StructureDefinition-blood-service-registration-observation.html). Она описывает объём и гематокрит компонента, осложнения донации и трансфузии, отчёты об остатках, групповые запросы на поставку и выдачу единиц реципиентам.

[Форма 003 - медицинская карта стационарного больного](StructureDefinition-form-003-inpatient-medical-record-composition.html) профилирована как FHIR-документ, охватывающий административные и личные сведения, поступление, осмотр при поступлении, первичный осмотр, план и результаты обследования, диагнозы, операции, листы назначений и процедур, температурный лист, течение болезни, исход лечения, временную нетрудоспособность, патологоанатомическое заключение и ответственных лиц в 20 разделах Composition. Для неё есть пример документа-Bundle и [страница пополевого сопоставления](form-003-mapping.html). Сопутствующая терминология: локальные кодовые системы метода анестезии, [обстоятельств смерти](CodeSystem-death-context-cs.html), [больничной диеты](CodeSystem-hospital-diet-type-cs.html), [способа транспортировки пациента](CodeSystem-patient-transport-mobility-cs.html) и [трудоспособности](CodeSystem-work-capacity-status-cs.html), каждая со своим набором значений, а также коды [наблюдений](CodeSystem-form-003-observation-code-cs.html) и [разделов](CodeSystem-form-003-section-cs.html) Формы 003.

[Форма 027, выписка из медицинской карты пациента](StructureDefinition-form-027-medical-record-extract-composition.html), профилирована как FHIR-документ: регистрационные и личные данные, адрес, направление и диагноз, клинические данные, лечение и рекомендации, последующие мероприятия и ответственные лица в 8 разделах Composition. К ней прилагаются пример документа (Bundle) и [страница пополевого сопоставления](form-027-mapping.html). В кодовую систему [категорий документов](CodeSystem-document-category-cs.html) добавлен код `form-027`.

[Форма 044, медицинская справка для выезжающих за границу](StructureDefinition-form-044-travel-clearance-composition.html), описана как FHIR-документ: личные данные, перенесённые инфекционные заболевания, заключение комиссии о допуске к выезду со страной назначения и сроком командировки, место жительства и председатель и члены комиссии в 5 разделах Composition. В комплекте пример документа (Bundle) и [страница пополевого сопоставления](form-044-mapping.html). Номер справки использует новую систему идентификаторов [номера медицинской справки](NamingSystem-medical-certificate-number-system.html) `https://dhp.uz/fhir/core/sid/doc/uz/medical-certificate-number`, в кодовую систему [категорий документов](CodeSystem-document-category-cs.html) добавлен код `form-044`, а локальные [коды наблюдений Формы 044](CodeSystem-form-044-observation-code-cs.html) описывают заключение о допуске к выезду и срок командировки.

#### Изменено

Composition для [Форма 011](StructureDefinition-form-011-hemodialysis-composition.html), [Форма 066](StructureDefinition-form-066-hospital-discharge-composition.html), [Форма 066-1](StructureDefinition-form-066-1-psychiatric-discharge-composition.html) и [Форма 130](StructureDefinition-form-130-laboratory-test-results-composition.html) больше не фиксируют `status` как `final`, поэтому документ может проходить [жизненный цикл](document-statuses.html) через `preliminary`, `amended` и `entered-in-error`.

JSON-копия ресурса на каждом языке теперь сохраняет остальные языки в расширениях `translation`, как в пакете; раньше в JSON по ссылкам с английских, русских и узбекских страниц они удалялись.

Записи CarePlan в Composition [Форма 111](StructureDefinition-form-111-pregnant-woman-individual-card-composition.html) ссылаются на UZ Core CarePlan, а не на любой CarePlan.

Кодировки ICHI в примере Формы 066 указывают версию ICHI `2026.9.17`, а кодировка ICCC-3 в примере [Cancer Condition](StructureDefinition-cancer-condition.html) - версию `0.13.0`, как требует UZ Core 0.13.0.

На каждой странице Questionnaire ссылка, которая открывала форму в NLM form viewer, теперь открывает её на странице [вопросников](forms.html), и страницы гепатита, скрининга рака шейки матки и молочной железы и Формы 096 ссылаются на вопросники туда же. Примеры ответов на вопросники риска скрининга ссылаются на вопросники без версии.

Набор значений [характеристик околоплодных вод](ValueSet-amniotic-fluid-characteristic-vs.html) и дополнение SNOMED CT Формы 096 используют актуальное отображение `Amniotic fluid clear` для `168090003`.

Руководство зависит от [UZ Core 0.13.0](https://dhp.uz/fhir/core/changelog.html). [Narcology and Psychiatry Flag](StructureDefinition-narcology-psychiatry-flag.html) основан на [UZ Core Flag](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-flag.html), а [Sick Leave CarePlan](StructureDefinition-sick-leave-careplan.html) - на [UZ Core CarePlan](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-careplan.html). Локальные `flag-status-cs` и `flag-status-vs` удалены: статус флага использует набор значений UZ Core [Flag status](https://dhp.uz/fhir/core/ru/ValueSet-flag-status-vs.html) с теми же кодами HL7.

#### Документация

Каждая страница сопоставления формы ссылается на свой том [обзора форм](forms-overview.html) и даёт ссылку на профиль только при первом упоминании. Заголовки таблиц на странице [гепатита](hepatitis.html) совпадают с другими страницами интеграций.

[Обзор форм](forms-overview.html) и страницы его 11 томов вместе с диаграммами доступны на русском и узбекском языках.

Страницы сопоставления [Формы 066](form-066-mapping.html) и [Формы 097](form-097-mapping.html) относят номер медицинской карты к Encounter.identifier с системой `https://dhp.uz/fhir/core/sid/doc/uz/medical-record-number`, как в примерах, а не к Composition.identifier.

### Версия 0.12.1

#### Изменено

Наборы значений [формы 097](form-097-mapping.html) и [формы 111](form-111-mapping.html) ссылаются на свои дополнения SNOMED CT и LOINC, поэтому их коды отображаются на русском и узбекском.

Организации в примерах [формы 097](form-097-mapping.html) идентифицируются по ИНН Soliq, как и в примерах других форм начиная с 0.12.0. Medication витамина K - UZ Core Medication с кодом МНН, а документ датирован выпиской.

Записи раздела профилактики и иммунизации [формы 097](StructureDefinition-form-097-newborn-development-composition.html) ссылаются на [UZ Core Immunization](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-immunization.html) вместо любого Immunization, поэтому прививки в форме 097 соответствуют UZ Core.

Системы кодов и наборы значений оценки компонентов Апгар, базового цвета кожи новорождённого и места ухода за новорождённым (`apgar-component-score-cs`, `newborn-skin-color-basic-cs`, `newborn-care-location-cs` и их наборы значений `-vs`) удалены. Ни один профиль к ним не привязан: форма 097 кодирует оценку по Апгар кодом LOINC, а цвет кожи - из [Newborn Skin Color Detailed](ValueSet-newborn-skin-color-detailed-vs.html).

Записи регистрационного раздела [формы 111](StructureDefinition-form-111-pregnant-woman-individual-card-composition.html) также могут быть [UZ Core Socioeconomic Observation](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-socioeconomic-observation.html). В [Previous Pregnancy Outcome](ValueSet-form111-previous-pregnancy-outcome-vs.html) добавлен выкидыш (SNOMED CT `17369002`). [Сопоставление формы 111](form-111-mapping.html) описывает жизненный цикл Composition.status: `preliminary`, пока карта открыта, `final` после её закрытия, `amended` для последующих исправлений и `entered-in-error`, если карта отозвана как ошибочная. [Номер индивидуальной карты беременной](NamingSystem-antenatal-card-number-system.html) передаётся в EpisodeOfCare.identifier, а не в Encounter.identifier.

### Версия 0.12.0

#### Добавлено

[Форма 111 - индивидуальная карта беременной и родильницы](StructureDefinition-form-111-pregnant-woman-individual-card-composition.html) профилирована как FHIR-документ, охватывающий постановку на учёт, диагноз, исход беременности, анамнез, осмотры, повторные визиты, подготовку к родам, патронажные визиты, оценку перинатального риска и заключения специалистов в 16 разделах Composition. Для неё есть пример документа-Bundle и [страница пополевого сопоставления](form-111-mapping.html).

[История родов, форма 096](StructureDefinition-form-096-maternity-medical-record-composition.html), профилирована как документ FHIR: поступление, медицинский и акушерский анамнез, текущая беременность, акушерский осмотр, течение родов, запись о новорождённом, послеродовой период, назначения лекарств, исследований и процедур, использованные материалы, листки нетрудоспособности и ответственные лица - в 13 разделах Composition. Добавлены примеры документов, в том числе с антенатальной и интранатальной гибелью плода, и [страница сопоставления полей](form-096-mapping.html). Поля, общие с формой 111, используют те же коды, что и в форме 111. Каждый новорождённый - отдельный Patient, который идентифицируется номером медкарты DMED, пока у него нет ПИНФЛ; форма 097 использует тот же Patient и добавляет ПИНФЛ, когда он выдан.

[Медицинская карта развития новорождённого, форма 097](StructureDefinition-form-097-newborn-development-composition.html), профилирована как документ FHIR: сведения о матери и антенатальный анамнез, роды, первичный осмотр новорождённого, вскармливание, ежедневное наблюдение и осмотр врача, масса тела, профилактика и иммунизация, скрининг, выписка, перевод или смерть - в 11 разделах Composition. Добавлены примеры документов, в том числе с живорождением и мертворождением, и [страница сопоставления полей](form-097-mapping.html).

Для ролей пользователей [Канцер-регистра](cancer.html) добавлены [система кодов](CodeSystem-cancer-registry-roles-cs.html) и [ConceptMap](ConceptMap-cancer-registry-role-to-dhp-position-cm.html) на коды должностей и профессий UZ Core: системный администратор, регистратор, администратор учреждения и исследователь.

Терминология скрининга получила переводы на узбекский и русский. Наборы значений скрининга ссылаются на новое [дополнение SNOMED CT](CodeSystem-screening-snomed-translations-cs.html) на 202 концепта, а [дополнение LOINC](CodeSystem-screening-laboratory-cs.html) выросло с 3 до 41 кода. Его коды жидкостной цитологии и ВПЧ теперь называют само исследование, а не взятие мазка.

#### Изменено

Руководство собирается на [UZ Core 0.12.0](https://dhp.uz/fhir/core/changelog.html). Его единственное несовместимое изменение, система идентификатора сертификата специалиста, это руководство не затрагивает. UZ Core теперь сам переводит код действия `order-service`, поэтому собственное дополнение кодов действий здесь удалено.

Организации в примерах [формы 066](form-066-mapping.html), [формы 066-1](form-066-1-mapping.html) и [формы 111](form-111-mapping.html) идентифицируются по ИНН Soliq в срезе `taxId` профиля UZ Core Organization (`https://dhp.uz/fhir/core/sid/org/uz/soliq`). Локальная система идентификаторов [кода организации](NamingSystem-organization-code.html) `https://dhp.uz/fhir/core/sid/uz/organization-code` выведена из употребления: её канонический URL сохраняется, но в новых данных её использовать не следует.

#### Несовместимые изменения

Заключения кольпоскопии в [скрининге рака шейки матки](cervical-breast-cancer-screening.html) кодируются в SNOMED CT, где в нём есть такой концепт. В локальной [системе кодов кольпоскопии](CodeSystem-screening-colposcopy-cs.html) остались только два заключения, которых нет в SNOMED CT, под новыми кодами, а в [наборе значений](ValueSet-screening-colposcopy-vs.html) появились три заключения, которых раньше не было. Отправители меняют код, а для строк SNOMED CT и систему:

| Заключение | Старый код | Новый код |
|---|---|---|
| NILM (норма) | `scr-colpo-1` | SNOMED CT `373887005` |
| LSIL | `scr-colpo-2` | SNOMED CT `416030007` |
| HSIL | `scr-colpo-3` | SNOMED CT `22725004` |
| Атипичное изменение | `scr-colpo-4` | `scrn-0091-00004` |
| ASC-H | - | SNOMED CT `373878001` |
| CIN 1 | - | SNOMED CT `285836003` |
| CIN 2+ | - | `scrn-0091-00007` |

#### Документация

[Обзор форм](forms-overview.html) раскладывает формы первичной медицинской документации приказа Минздрава № 399 по его 11 томам и по повторяющимся типам документов, общим для томов, со страницей и диаграммой на каждый том. Он доступен только на английском.

Строки идентификаторов на страницах маппинга [формы 066-1](form-066-1-mapping.html) и [гепатита](hepatitis.html) указывают систему и тип каждого идентификатора.

Пример ответа на опросник скрининга рака шейки матки теперь называется [example-cervical-screening-response](QuestionnaireResponse-example-cervical-screening-response.html), так как прежний id был слишком длинным для пакета.

### Версия 0.11.1

#### Добавлено

Раздел [Планы скрининга и приглашения](cervical-breast-cancer-screening.html#screening-plans) на странице скрининга описывает, как программа скрининга приглашает пациента и ведёт его план на существующих профилях UZ Core, без собственных новых профилей. UZ Core ActivityDefinition служит шаблоном приглашения (`kind` = `ServiceRequest`, `intent` = `plan`), UZ Core PlanDefinition закрепляет его с версией, а план пациента - это UZ Core ServiceRequest с `intent` = `plan`, категорией приглашения на скрининг и одним идентификатором программы. Статусом плана управляет МИС: DMED завершает свой план после сохранения опросника, а ВПЧ держит план активным между раундами скрининга. DHP не выводит завершение плана из результатов.

#### Изменено

Руководство собирается на [UZ Core 0.11.1](https://dhp.uz/fhir/core/changelog.html), где ActivityDefinition `kind` допускает ServiceRequest.

В [Screening Pathology Service Request](StructureDefinition-screening-pathology-service-request.html) `basedOn` допускает 1..* вместо 1..1, а в [Screening Immunohistochemistry Observation](StructureDefinition-screening-immunohistochemistry-observation.html) `basedOn` - 0..* вместо 0..1, чтобы ссылаться и на клиническое направление, и на план скрининга. Существующие ресурсы остаются валидными.

[ScreeningComposition](StructureDefinition-screening-composition.html) выведен из употребления (retired). Новые процессы скрининга его не используют, но канонический URL, структура и примеры сохранены, поэтому документы, которые ВПЧ продолжает отправлять, по-прежнему проходят проверку.

#### Несовместимые изменения

Опросники DMED по скринингу рака [молочной железы](Questionnaire-BreastCancerScreeningQuestionnaire.html) и [шейки матки](Questionnaire-CervicalCancerScreeningQuestionnaire.html) содержат идентификаторы программ `mserv-0007-00007` и `mserv-0007-00009` вместо `268547008` и `171149006`, которые теперь обозначают только программы скрининга ВПЧ. Их клинические коды и подсчёт баллов не изменились.

#### Документация

На странице [скрининга рака шейки матки и молочной железы](cervical-breast-cancer-screening.html) идентификатор программы описан коротким списком: где он указывается и какие есть исключения, а связь плана скрининга с записью показана на отдельной схеме. На основной схеме скрининга исправлены кардинальности `basedOn`.

### Версия 0.11.0

#### Изменено

Руководство собирается на [UZ Core 0.11.0](https://dhp.uz/fhir/core/changelog.html). Из его несовместимых изменений это руководство затрагивает только удаление кодов скрининга, и скрининговые опросники ниже уже перешли с них на SNOMED CT.

Скрининговые опросники теперь содержат `Questionnaire.code` в SNOMED CT - тот же концепт, что и в идентификаторе типа программы: [предтестовая вероятность ИБС](Questionnaire-IhdPretestQuestionnaire.html), [фертильность](Questionnaire-FertilityQuestionnaire.html), [гельминтозы](Questionnaire-HelminthScreeningQuestionnaire.html), [риск сердечно-сосудистых заболеваний](Questionnaire-CVDRiskScreeningQuestionnaire.html), [сахарный диабет](Questionnaire-DiabetesScreeningQuestionnaire.html), [рак молочной железы](Questionnaire-BreastCancerScreeningQuestionnaire.html), [онкогематология](Questionnaire-OncohematologyScreeningQuestionnaire.html) и [рак шейки матки](Questionnaire-CervicalCancerScreeningQuestionnaire.html). Ранее они содержали код из `screening-code-cs` UZ Core, который UZ Core 0.11.0 удаляет в пользу SNOMED CT. [Цереброваскулярный](Questionnaire-CerebrovascularScreeningQuestionnaire.html) опросник сохраняет `screening-code-cs#mserv-0007-00003`, так как подходящего концепта SNOMED CT для него нет.

Для идентификатора [типа скрининговой программы](https://dhp.uz/fhir/core/ru/NamingSystem-uzb-health-program.html) помимо кодов SNOMED CT и `mserv-0007-00003` теперь описано третье значение - `breast-cervical-unspecified`. Его записывает система скрининга ВПЧ на ресурс, созданный в рамках скрининга рака молочной железы и шейки матки, но который нельзя отнести ни к одной из программ: Condition, чей код МКБ-10 не входит ни в один из списков программ или входит в оба, и направление в филиал РСНПМЦОиР или РСНПМЦЗМиР. Такой ресурс содержит ровно один идентификатор типа программы.

#### Документация

На страницах [онкологии](cancer.html) и [гепатита](hepatitis.html) появилась схема связей между ресурсами. Схемы на страницах остальных интеграций теперь включают все профили интеграции (кроме итогового документа скрининга ScreeningComposition), а ошибочные кратности исправлены. Все схемы показывают клинический граф, без ссылок на организации, медработников и других участников.

### Версия 0.10.0

#### Добавлено

[Онкологический регистр](cancer.html) теперь представлен моделью FHIR, построенной по образцу [mCODE](https://hl7.org/fhir/us/mcode/STU4/) там, где это позволяют данные регистра. [Cancer Condition](StructureDefinition-cancer-condition.html) содержит диагноз, идентификатор регистра, латеральность и обстоятельства выявления, [Cancer Episode Of Care](StructureDefinition-cancer-episode-of-care.html) объединяет курс лечения, а [Cancer Encounter](StructureDefinition-cancer-encounter.html) - визит в его рамках. Шесть профилей Observation фиксируют морфологию и поведение опухоли, степень дифференцировки, метастазы, категории TNM и стадию TNM.

Для кодирования используются ICD-10, ICD-O-3, SNOMED CT и LOINC там, где они есть, а локальные системы кодов - для понятий регистра, таких как обстоятельства выявления, метод подтверждения и цель лечения. Три ConceptMap переводят собственные справочные идентификаторы регистра для статуса, ICD-10 и топографии ICD-O-3 в коды, которые ожидает DHP.

У регистра гепатитов тоже есть модель: [Hepatitis Patient](StructureDefinition-hepatitis-patient.html), [Condition](StructureDefinition-hepatitis-condition.html), [Episode Of Care](StructureDefinition-hepatitis-episode-of-care.html), [Encounter](StructureDefinition-hepatitis-encounter.html), профили Observation для лабораторных и ультразвуковых исследований, а также [Questionnaire](StructureDefinition-hepatitis-questionnaire.html) и [ответ на него](StructureDefinition-hepatitis-questionnaire-response.html) для опросника лечения - вместо непрофилированных примеров, которые поставлялись в 0.9.0. Записи несут идентификатор регистра в системе `https://dhp.uz/fhir/core/sid/reg/uz/hepatitis`. [Сопоставление регистра гепатитов](hepatitis.html) описывает каждое поле.

Код операции в [выписной карте формы 066](form-066-mapping.html) теперь код ICHI. [Form 066 Surgical Procedure](StructureDefinition-form-066-surgical-procedure.html) профилирует Procedure, на который ссылается раздел хирургических вмешательств, и привязывает `Procedure.code` к [ICHI Codes Accepted by DMED](ValueSet-dmed-ichi-vs.html). Раньше раздел принимал любой Procedure.

[ICHI Codes Accepted by DMED](ValueSet-dmed-ichi-vs.html) перечисляет 6 853 кода, которые есть в DMED: 6 176 из 9 428 стержневых кодов, публикуемых ВОЗ сейчас, плюс 677 кодов, которые ВОЗ с тех пор убрала. Убранные помечены `inactive` в [системе кодов](https://dhp.uz/fhir/core/CodeSystem-who-ichi.html) и допускаются здесь, чтобы записи, уже имеющиеся в DMED, оставались валидными, но использовать их в дальнейшем не следует. Процедуру, которую платформа кодирует сама, выбирают из [ICHI Codes](https://dhp.uz/fhir/core/ValueSet-ichi-vs.html) в UZ Core.

[Категории риска по предтестовой вероятности ИБС](CodeSystem-ihd-risk-category-cs.html) теперь публикуются здесь. [Опросник предтестовой вероятности ИБС](Questionnaire-IhdPretestQuestionnaire.html) уже использовал их в ответах на вопрос о категории риска, но под каноническим URL UZ Core, которого нет ни в одном релизе UZ Core.

#### Изменено

Гайд собирается на основе [UZ Core 0.10.0](https://dhp.uz/fhir/core/changelog.html), где публикуется система кодов ICHI, нужная форме 066, и привязка `Procedure.code` ослаблена до extensible.

Опросники по [сахарному диабету](Questionnaire-DiabetesScreeningQuestionnaire.html), [онкогематологии](Questionnaire-OncohematologyScreeningQuestionnaire.html), [раку молочной железы](Questionnaire-BreastCancerScreeningQuestionnaire.html), [раку шейки матки](Questionnaire-CervicalCancerScreeningQuestionnaire.html) и [фертильности](Questionnaire-FertilityQuestionnaire.html) теперь содержат `Questionnaire.code` из `screening-code-cs` UZ Core, как уже содержали остальные четыре скрининговых опросника.

[Ответ на опросник фертильности с установленным бесплодием](QuestionnaireResponse-example-fertility-questionnaire-response-infertility.html) показывает два диагноза по МКБ-10, каждый из которых записан отдельным Condition ([первый](Condition-example-fertility-infertility-condition.html), [второй](Condition-example-fertility-infertility-condition-2.html)), чей `evidence` ссылается на этот ответ.

Опросники по [сахарному диабету](Questionnaire-DiabetesScreeningQuestionnaire.html) и [сердечно-сосудистому риску](Questionnaire-CVDRiskScreeningQuestionnaire.html) теперь подсчитывают баллы по тем ответам, которые в них действительно есть. Опросник диабета сравнивал возраст, окружность талии и семейный анамнез с кодами, которых нет ни в одном варианте ответа, поэтому эти вопросы всегда давали 0 баллов; опросник сердечно-сосудистого риска сравнивал курение с устаревшим локальным кодом, поэтому курящие искались в половине таблицы ВОЗ/МОАГ для некурящих. Ответы не изменились.

Версии всех артефактов имеют вид `MAJOR.MINOR.PATCH`. [Опросник скрининга сахарного диабета](Questionnaire-DiabetesScreeningQuestionnaire.html) и [шаблон скринингового анкетирования](Questionnaire-screening-intake-template.html) объявляли версии `1.0` и `1.1`; теперь они объявляют `1.0.0` и `1.1.0`.

Каждый опросник теперь указывает интеграцию, к которой относится, в контексте использования `program`: у девяти скрининговых опросников и опросника по гепатиту его не было, и на странице [опросников](forms.html) они оставались без группы. В [Integration Area](CodeSystem-integration-area-cs.html) добавлен код `hepatitis`, а `screening` теперь охватывает всю скрининговую службу, а не только скрининг рака шейки матки и молочной железы.

#### Несовместимые изменения

Системы идентификаторов Скрининга теперь следуют шаблону `https://dhp.uz/fhir/core/sid/{namespace}/{country}/{type}`. У двух из них не было сегмента пространства имён, а идентификатор случая общественного здравоохранения находился в пространстве организаций, хотя идентифицирует случаи, а не организации. Записи и случаи перенесены в пространство `doc`, тип программы - в общую систему программ `prg`, которую любая программа здравоохранения может использовать со своим значением. Значения идентификаторов не меняются; отправителям нужно сменить систему:

| Идентификатор | Прежняя система | Новая система |
|---|---|---|
| [Запись Скрининга](NamingSystem-screening-identifier-system.html) | `https://dhp.uz/fhir/core/sid/uz/screening` | `https://dhp.uz/fhir/core/sid/doc/uz/screening` |
| [Случай общественного здравоохранения](NamingSystem-ScreeningPublicHealthCaseNamingSystem.html) | `https://dhp.uz/fhir/core/sid/org/uz/screening` | `https://dhp.uz/fhir/core/sid/doc/uz/screening-case` |
| [Тип программы скрининга](https://dhp.uz/fhir/core/ru/NamingSystem-uzb-health-program.html) | `https://dhp.uz/fhir/core/sid/uz/screening-program-type` | `https://dhp.uz/fhir/core/sid/prg/uz/program` |

Система имён для ПИНФЛ Узбекистана удалена. ПИНФЛ - это национальный идентификатор, который UZ Core уже определяет как `https://dhp.uz/fhir/core/sid/pid/uz/ni`; передавайте его в этой системе вместо `https://dhp.uz/fhir/core/sid/uz/pinfl`.

Вопрос `infertility-icd-diagnosis` опросника фертильности теперь имеет тип `coding` с привязкой к МКБ-10 и допускает несколько ответов вместо свободного текста `string`. Ответы должны передавать по одному `valueCoding` на каждый диагноз вместо `valueString`.

Коды категорий риска ИБС `low`, `medium` и `high` сохраняются, но их система меняется с `https://terminology.dhp.uz/fhir/core/CodeSystem/ihd-risk-category-cs` на `https://terminology.dhp.uz/fhir/integrations/CodeSystem/ihd-risk-category-cs`.

### Версия 0.9.0

#### Добавлено

Девять скрининговых опросников, используемых DMed, опубликованы как определения: [риск сердечно-сосудистых заболеваний](Questionnaire-CVDRiskScreeningQuestionnaire.html), [цереброваскулярная патология](Questionnaire-CerebrovascularScreeningQuestionnaire.html), [сахарный диабет](Questionnaire-DiabetesScreeningQuestionnaire.html), [предтестовая вероятность ИБС](Questionnaire-IhdPretestQuestionnaire.html), [онкогематология](Questionnaire-OncohematologyScreeningQuestionnaire.html), [рак молочной железы](Questionnaire-BreastCancerScreeningQuestionnaire.html), [рак шейки матки](Questionnaire-CervicalCancerScreeningQuestionnaire.html), [гельминтозы](Questionnaire-HelminthScreeningQuestionnaire.html) и [фертильность](Questionnaire-FertilityQuestionnaire.html). Каждый подсчитывает ответы через `calculatedExpression` из SDC и относит сумму к категории риска - [рак молочной железы](CodeSystem-breast-cancer-risk-category-cs.html), [цереброваскулярная патология](CodeSystem-cerebrovascular-risk-category-cs.html), [сердечно-сосудистые заболевания](CodeSystem-cvd-risk-category-cs.html) и [сахарный диабет](CodeSystem-diabetes-risk-category-cs.html), - определяющей рекомендуемое наблюдение. Опросник сердечно-сосудистого риска и его категории риска перенесены сюда из UZ Core 0.9.0.

Терминология ответов для них включает ответы цереброваскулярного опросника об [артериальном давлении](CodeSystem-cerebrovascular-blood-pressure-status-cs.html), [холестерине](CodeSystem-cerebrovascular-cholesterol-status-cs.html), [сахарном диабете](CodeSystem-cerebrovascular-diabetes-status-cs.html), [заболеваниях сердца](CodeSystem-cerebrovascular-heart-condition-cs.html), [семейном анамнезе](CodeSystem-cerebrovascular-family-history-cs.html), [курении](CodeSystem-cerebrovascular-smoking-status-cs.html), [алкоголе и стрессе](CodeSystem-cerebrovascular-alcohol-stress-level-cs.html) и [физической активности](CodeSystem-cerebrovascular-physical-activity-cs.html), [тип боли в груди при ИБС](CodeSystem-ihd-chest-pain-type-cs.html), а также наборы значений ответов о [сахарном диабете](ValueSet-screening-diabetes-vs.html), [употреблении табака](ValueSet-cvd-tobacco-use-vs.html), [раке шейки матки](ValueSet-cervical-cancer-screening-questionnaire-vs.html) и [фертильности](ValueSet-fertility-questionnaire-vs.html); последние три кодируются в SNOMED CT с узбекскими обозначениями.

Ресурсы, относящиеся к одной скрининговой программе, теперь несут идентификатор из новой системы имён [типа скрининговой программы](https://dhp.uz/fhir/core/ru/NamingSystem-uzb-health-program.html) со значением кода программы в SNOMED CT. Его записывают и DMed, и система скрининга ВПЧ на клинических и рабочих ресурсах, но не на Patient, Practitioner и PractitionerRole.

Патоморфологическое заключение получило локальные коды на то, чего нет в SNOMED CT: подтипы [морфологии при гистологии шейки матки](CodeSystem-screening-cervical-histology-morphology-cs.html), типы материала при [биопсии шейки матки](CodeSystem-screening-cervical-material-type-cs.html) и [цитологии молочной железы](CodeSystem-screening-breast-cytology-material-type-cs.html), а также [типы хирургических вмешательств на молочной железе](CodeSystem-screening-breast-surgical-procedure-type-cs.html). [Гистологический тип опухоли молочной железы](ValueSet-screening-breast-histologic-type-vs.html) пополнился восемью подтипами.

Скрининговые опросники теперь указывают интеграцию, из которой они происходят, в контексте использования `program` с кодом из [области интеграции](ValueSet-integration-area-vs.html): запрос `GET [base]/Questionnaire?context-type-value=program$https://terminology.dhp.uz/fhir/integrations/CodeSystem/integration-area-cs|screening` возвращает формы одной службы, а страница [опросников](forms.html) группирует список форм так же.

#### Изменено

Локальные коды заменены кодами SNOMED CT везде, где есть подходящее понятие, а локальным кодовым системам оставлен остаток: четыре составных описания цвета и консистенции в [типе выделений из влагалища](ValueSet-screening-vaginal-discharge-type-vs.html), один код в [характере мочеиспускания](ValueSet-screening-urination-characteristic-vs.html), IV степень в [степени ожирения](ValueSet-screening-obesity-degree-vs.html) и «относительно удовлетворительное» в [общем состоянии](ValueSet-screening-general-condition-vs.html); состояние [подмышечных](ValueSet-screening-ultrasound-axillary-node-status-vs.html) и [интрамаммарных лимфоузлов](ValueSet-screening-ultrasound-intramammary-node-status-vs.html) теперь целиком из SNOMED CT.

Наборы значений расширены ответами, которых не хватало исходным формам: по одному понятию SNOMED CT в [оценке при пальпации молочной железы](ValueSet-screening-breast-palpation-assessment-vs.html) и [исходе беременности](ValueSet-screening-pregnancy-outcome-vs.html), «не изменено» и «выражена» в [ретромаммарном пространстве](CodeSystem-screening-ultrasound-retromammary-space-cs.html) и [подкожной жировой клетчатке](CodeSystem-screening-ultrasound-subcutaneous-fat-cs.html), шесть обозначений в дополнениях [участков тела](CodeSystem-screening-body-site-cs.html) и [диагностических процедур](CodeSystem-screening-diagnostic-procedure-cs.html).

Дополнение LOINC [лабораторных исследований скрининга](CodeSystem-screening-laboratory-cs.html) теперь объявляет версию 2.82.0 вместо 2.82.

Из примера пациента с гепатитом убрано гражданство: `iso-3166-2-vs` в UZ Core объявляет обязательное дополнение к `urn:iso:std:iso:3166`, которого нет ни в одном FHIR-пакете, поэтому валидатор отклоняет любой экземпляр, связанный с этим набором. Гражданство вернётся, когда набор значений в core будет исправлен.

Руководство теперь собирается на [UZ Core 0.9.0](https://dhp.uz/fhir/core/changelog.html). Ни одно из его несовместимых изменений этого руководства не затрагивает.

#### Несовместимые изменения

`meta` и `meta.source` теперь 1..1 и Must Support в профилях [Screening Composition](StructureDefinition-screening-composition.html), [DiagnosticReport](StructureDefinition-screening-diagnostic-report.html), [DocumentReference](StructureDefinition-screening-document-reference.html), [Observation](StructureDefinition-screening-observation.html) и [ServiceRequest](StructureDefinition-screening-service-request.html), а инвариант требует `https://dhp.uz/fhir/source/screening` или `https://dhp.uz/fhir/source/dmed`, указывающего создавшую ресурс систему. Существующие экземпляры должны его добавить.

Код врача акушера-гинеколога в [ролях скрининга](CodeSystem-screening-roles-cs.html) сокращён с `his_centre_obstetrics_gynecology_obstetrician_gynecologist` до `his_centre_obgyn_obstetrician_gynecologist`.

Локальные коды, покрытые SNOMED CT, удалены и должны быть переведены: `scrn-0019-00003`, `scrn-0019-00005`, `scrn-0019-00006` и `scrn-0019-00008` (выделения из влагалища), `scrn-0016-00001`, `scrn-0016-00002` и `scrn-0016-00003` (мочеиспускание), `scrn-0048-00001` и `scrn-0048-00002` (состояние подмышечных лимфоузлов). [Степень ожирения](ValueSet-screening-obesity-degree-vs.html) также сменила допустимые понятия SNOMED CT с `162864005` и `83911000119104` на `443371000124107`, `443381000124105` и `819948005`.

#### Документация

Страницы [скрининга](cervical-breast-cancer-screening.html), [туберкулёза](dhis-tuberculosis.html), [наркологии](narcology.html), [психиатрии](psychiatry.html) и [листа нетрудоспособности](sick-leave.html) теперь открываются диаграммой модели ресурсов - на каждом из трёх языков.

Пункт меню и заголовок страницы «Формы» переименованы в «Опросники».

### Версия 0.8.0

#### Добавлено

##### Наркология

Теперь охвачен [наркологический регистр](narcology.html). [Narcology EpisodeOfCare](StructureDefinition-narcology-episode-of-care.html) - это регистрация пациента, несущая группу динамического наблюдения, в которую он помещён, [Narcology Observation](StructureDefinition-narcology-observation.html) - решение врачебно-консультативной комиссии, а [Narcology and Psychiatry Flag](StructureDefinition-narcology-psychiatry-flag.html) - сведения регистра, которые медицинский работник должен знать до начала лечения пациента, такие как социальная опасность или принудительное лечение. Группы наблюдения кодируются [группами типов эпизода](ValueSet-narcology-psychiatry-episode-of-care-type-group-vs.html), а флаги - кодами [флагов регистра](ValueSet-narcology-psychiatry-registry-flag-vs.html) и [статусов флага](https://dhp.uz/fhir/core/ru/ValueSet-flag-status-vs.html); каждая из этих систем сопоставлена с SNOMED CT: [группы типов](ConceptMap-narcology-psychiatry-episode-of-care-type-group-to-snomed.html), [флаги регистра](ConceptMap-narcology-psychiatry-registry-flag-to-snomed.html) и [типы ресурсов](ConceptMap-type-resource-to-snomed.html).

##### Психиатрия

[Психиатрический регистр](psychiatry.html) построен по той же модели и использует ту же терминологию и тот же профиль Flag. [Psychiatry EpisodeOfCare](StructureDefinition-psychiatry-episode-of-care.html) несёт регистрацию, её вид услуги и группу наблюдения, [Psychiatry Condition](StructureDefinition-psychiatry-condition.html) - диагноз, а [Psychiatry Commission Observation](StructureDefinition-psychiatry-commission-observation.html) - заключение комиссии. Регистрации идентифицируются через системы имён [наркологического](NamingSystem-narko-identifier.html) и [психиатрического](NamingSystem-psychiatry-identifier.html) регистров.

##### Скрининг рака шейки матки и молочной железы

Интеграция скрининга существенно улучшена. Теперь она охватывает весь патоморфологический маршрут: [Screening Pathology Service Request](StructureDefinition-screening-pathology-service-request.html) назначает исследование и указывает в деталях заказа, какой материал направляется; [Screening Breast Biopsy Service Request](StructureDefinition-screening-breast-biopsy-service-request.html) и [Screening Breast Biopsy Procedure](StructureDefinition-screening-breast-biopsy-procedure.html) описывают саму биопсию, а [Screening Specimen](StructureDefinition-screening-specimen.html) - собранный материал. Результаты возвращаются как наблюдения [гистологии молочной железы](StructureDefinition-screening-breast-histology-observation.html), [гистологии шейки матки](StructureDefinition-screening-cervical-histology-observation.html), [цитологии молочной железы](StructureDefinition-screening-breast-cytology-observation.html) и [иммуногистохимии](StructureDefinition-screening-immunohistochemistry-observation.html), а [Screening Special Treatment Observation](StructureDefinition-screening-special-treatment-observation.html) фиксирует лечение, полученное пациенткой до взятия материала.

Визуализация молочной железы теперь структурирована, а не записывается свободным текстом: [Screening Mammography Observation](StructureDefinition-screening-mammography-observation.html) и [Screening Breast Ultrasound Observation](StructureDefinition-screening-breast-ultrasound-observation.html) записывают параметры всей молочной железы и характеристики очагового образования как компоненты.

Цикл скрининга теперь можно опубликовать как документ. [Screening Composition](StructureDefinition-screening-composition.html) собирает ответы на опросники, результаты каждого шага и итоговый диагноз в загружаемую сводку, поставляемую в виде примера [документа-Bundle](Bundle-screening-composition-document-example.html). Сами опросники опубликованы как определения с примерами ответов: [риск рака молочной железы](Questionnaire-screening-breast-risk.html), [риск рака шейки матки](Questionnaire-screening-cervical-risk.html) и форма [осмотра женщины](Questionnaire-screening-woman-exam.html).

Шестьдесят кодовых систем и сто шесть наборов значений обеспечивают всю необходимую для этого терминологию. У УЗИ молочной железы есть набор значений для каждого описываемого параметра - от [состава молочной железы по ACR](ValueSet-screening-ultrasound-acr-composition-vs.html) и [эхогенности фиброгландулярной ткани](ValueSet-screening-ultrasound-fibroglandular-echogenicity-vs.html) через [форму](ValueSet-screening-ultrasound-lesion-shape-vs.html), [контур](ValueSet-screening-ultrasound-lesion-contour-vs.html), [эхогенность](ValueSet-screening-ultrasound-lesion-echogenicity-vs.html), [ориентацию](ValueSet-screening-ultrasound-lesion-orientation-vs.html) и [васкуляризацию](ValueSet-screening-ultrasound-lesion-vascularization-vs.html) образования до состояния [подмышечных](ValueSet-screening-ultrasound-axillary-node-status-vs.html) и [регионарных лимфоузлов](ValueSet-screening-ultrasound-regional-node-status-vs.html). Патоморфологическое заключение покрывают [гистологический тип опухоли молочной железы](ValueSet-screening-breast-histologic-type-vs.html), [степень дифференцировки при гистологии шейки матки](ValueSet-screening-cervical-histologic-grade-vs.html), патологические стадии [T](ValueSet-screening-pathological-t-vs.html), [N](ValueSet-screening-pathological-n-vs.html) и [M](ValueSet-screening-pathological-m-vs.html), [состояние края резекции](ValueSet-screening-resection-margin-status-vs.html), [лимфоваскулярная инвазия](ValueSet-screening-histology-lymphovascular-invasion-vs.html), [балл HER2 по иммуногистохимии](ValueSet-screening-her2-ihc-score-vs.html), [результат p16](ValueSet-screening-p16-result-vs.html) и [Йокогамская категория](ValueSet-screening-yokohama-category-vs.html). У гинекологического осмотра свои наборы, среди них [состояние шейки матки](ValueSet-screening-cervix-condition-vs.html), [выделения из влагалища](ValueSet-screening-vaginal-discharge-type-vs.html) и [пролапс стенок влагалища](ValueSet-screening-vaginal-wall-prolapse-vs.html), а у каждого вопроса опросников оценки риска есть набор значений для его ответов.

Четыре системы имён описывают идентификаторы, которыми обменивается Скрининг, - [идентификатор опросника](NamingSystem-ScreeningQuestionnaireIdNamingSystem.html) и [код опросника](NamingSystem-ScreeningQuestionnaireCodeNamingSystem.html), присваиваемые определению опросника, идентификатор [случая общественного здравоохранения](NamingSystem-ScreeningPublicHealthCaseNamingSystem.html) и исходный идентификатор [формы 025](NamingSystem-ScreeningForm025IdNamingSystem.html), - а вместе с ними добавлена система имён для ПИНФЛ Узбекистана.

#### Изменено

[Screening DiagnosticReport](StructureDefinition-screening-diagnostic-report.html) теперь помечает `supportingInfo` как Must Support, чтобы патоморфологическое заключение могло нести лечение, полученное пациенткой до взятия материала, рядом со своими результатами, а не на назначившем их запросе.

Дополнения SNOMED CT для [локализаций при скрининге](CodeSystem-screening-body-site-cs.html) и [диагностических процедур](CodeSystem-screening-diagnostic-procedure-cs.html) получили обозначения для соска молочной железы и гистологического исследования, а [коды наблюдений скрининга](ValueSet-screening-observation-codes-vs.html) теперь допускают также код результата цитологии молочной железы. Дополнение для локализаций при скрининге объявляло версией дополняемого SNOMED CT значение 5.0.0 - версию FHIR; теперь оно объявляет выпуск SNOMED CT 2026.1.0, как и остальные дополнения SNOMED CT.

#### Несовместимые изменения

Руководство теперь построено на [UZ Core 0.8.0](https://dhp.uz/fhir/core/changelog.html), который несёт собственные несовместимые изменения. Три из них затрагивают это руководство: лабораторный запрос в [форме 130](form-130-mapping.html) теперь соответствует UZ Core ServiceRequest, канонический URL которого перенесён с `https://dhp.uz/fhir/core/StructureDefinition/uz-core-servicerequest-laboratory` на `https://dhp.uz/fhir/core/StructureDefinition/uz-core-servicerequest`; `code` в UZ Core PractitionerRole стал обязательным, поэтому каждый PractitionerRole, которым обменивается это руководство, должен нести код должности; а коды типа покрытия перенумерованы, поэтому `dtsj-treated-case` в Coverage теперь `covtp-0001-00001`. Остальные перечислены в журнале изменений UZ Core.

Локальная кодовая система находок молочной железы, её дополнение SNOMED CT и ConceptMap между ними удалены. [Находки маммографии](ValueSet-screening-breast-finding-vs.html) ранее допускали весь SNOMED CT плюс один локальный код для макрокальцинатов; теперь набор перечисляет девять реально используемых понятий SNOMED CT. Находки, записанные под `https://terminology.dhp.uz/fhir/integrations/CodeSystem/screening-breast-finding-cs`, должны быть переписаны в SNOMED CT, а понятие SNOMED CT вне этих девяти больше не проходит валидацию.

#### Документация

На главной странице теперь изложено, как [идентифицируются версии](index.html): артефакты несут версию руководства, его старшая и младшая версии следуют выпуску UZ Core, на котором построено руководство, а дополнения-переводы вместо этого несут версию дополняемой ими кодовой системы.

### Версия 0.7.0

Первый опубликованный выпуск IG DHP Integrations. Нумерация начинается с 0.7.0, чтобы версия руководства совпадала с версией [UZ Core](https://dhp.uz/fhir/core/), на которой оно основано. Предыдущего выпуска для сравнения нет, поэтому эта запись описывает содержимое руководства.

#### Клинические документы

Четыре формы Министерства здравоохранения профилированы как FHIR-документы: [форма 011, сеанс гемодиализа](StructureDefinition-form-011-hemodialysis-composition.html), [форма 066, статистическая карта выбывшего из стационара](StructureDefinition-form-066-hospital-discharge-composition.html), [форма 066-1, статистическая карта выбывшего из психиатрического (наркологического) стационара](StructureDefinition-form-066-1-psychiatric-discharge-composition.html) и [форма 130, результаты лабораторных исследований](StructureDefinition-form-130-laboratory-test-results-composition.html). Для каждой есть пример документа-Bundle и страница сопоставления, связывающая каждое поле бумажной формы с элементом FHIR: [форма 011](form-011-mapping.html), [форма 066](form-066-mapping.html), [форма 066-1](form-066-1-mapping.html) и [форма 130](form-130-mapping.html).

Страница [категории и идентификаторы документов](document-categories.html) описывает, как классифицируются документы - через кодовую систему [категорий документов](CodeSystem-document-category-cs.html), содержащую номера форм Министерства здравоохранения, - и как официальные [номера форм](NamingSystem-doc-form-number.html) и [номера шаблонов](NamingSystem-doc-template-number.html) записываются наряду с идентификаторами отдельных экземпляров. Страница [жизненный цикл клинического документа](document-statuses.html) излагает используемые статусы Composition и переходы между ними.

Профиль [UZ Core Encounter 066](StructureDefinition-uz-core-encounter-066.html) добавляет расширение [источник поступления](StructureDefinition-admission-origin.html), фиксирующее, откуда пациент поступил до госпитализации. Кодовая система [роли диагноза](CodeSystem-diagnosis-role-integration.html) охватывает роли, которые различают эти формы: от диагноза направившего учреждения и диагноза при поступлении через основной, конкурирующий, сопутствующий и фоновый диагнозы до ролей, связанных со смертью.

#### Туберкулёз (DHIS)

Данные по туберкулёзу из DHIS передаются отдельными ресурсами, а не документами, и сопоставлены поле за полем на странице [интеграция по туберкулёзу](dhis-tuberculosis.html). [DHIS Condition](StructureDefinition-dhis-condition.html) содержит диагноз, [DHIS Episode of Care](StructureDefinition-dhis-episode-of-care.html) объединяет диагностику, лечение и наблюдение пациента, [DHIS Specimen](StructureDefinition-dhis-specimen.html) описывает материал, собранный для лабораторного исследования, а [DHIS Observation](StructureDefinition-dhis-observation.html) содержит результаты исследований и специализируется в [микроскопию мазка мокроты](StructureDefinition-dhis-observation-microscopy.html) с градацией бактериальной нагрузки, [результаты рентгенографии грудной клетки](StructureDefinition-dhis-observation-xray.html) и [результаты на ВИЧ-коинфекцию](StructureDefinition-dhis-observation-hiv.html).

Коды исходной системы опубликованы как кодовые системы - [диагнозы](CodeSystem-dhis-condition-code-cs.html), [коды исследований](CodeSystem-dhis-observation-code-cs.html), [компоненты](CodeSystem-dhis-observation-component-code-cs.html), [результаты](CodeSystem-dhis-observation-codeable-concept-cs.html), [методы](CodeSystem-dhis-observation-method-cs.html), [типы образцов](CodeSystem-specimen-type-cs.html), [характеристики образцов](CodeSystem-specimen-feature-type-cs.html) и [лекарственная чувствительность](CodeSystem-tb-drug-sensitivity-cs.html), - и каждая сопоставлена со стандартом, чтобы получателям не приходилось зависеть от локальных кодов: [диагнозы](ConceptMap-dhis-tuberculosis-to-snomed.html), [результаты](ConceptMap-dhis-observation-result-to-snomed.html), [типы образцов](ConceptMap-specimen-type-conceptmap.html) и [характеристики образцов](ConceptMap-specimen-feature-type-to-snomed.html) - с SNOMED CT, [диагностические исследования](ConceptMap-dhis-observation-tuberculosis-code.html) и [компоненты лекарственной чувствительности](ConceptMap-dhis-observation-component-to-loinc.html) - с LOINC.

#### Скрининг рака шейки матки и молочной железы

Страница [интеграция скрининга](cervical-breast-cancer-screening.html) сопоставляет с FHIR систему скрининга рака шейки матки и раннего выявления рака молочной железы. [Screening Patient](StructureDefinition-screening-patient.html) и [Screening Practitioner](StructureDefinition-screening-practitioner.html) построены на профилях UZ Core; [Screening ServiceRequest](StructureDefinition-screening-service-request.html) - направления на исследования; [Screening Observation](StructureDefinition-screening-observation.html) - результаты и биометрические измерения; [Screening DiagnosticReport](StructureDefinition-screening-diagnostic-report.html) - итоговые заключения по маммографии, цитологии и кольпоскопии; [Screening DocumentReference](StructureDefinition-screening-document-reference.html) - формы согласия и протоколы.

Результаты кодируются системами [BI-RADS](CodeSystem-screening-birads-cs.html), [цитология шейки матки](CodeSystem-screening-cervical-cytology-cs.html), [кольпоскопия](CodeSystem-screening-colposcopy-cs.html), [ВПЧ](CodeSystem-screening-hpv-cs.html), [зона трансформации](CodeSystem-screening-transformation-zone-cs.html), находки маммографии, [плотность молочной железы](CodeSystem-screening-breast-form-cs.html), [качество изображения](CodeSystem-screening-image-quality-cs.html) и [квадрант молочной железы](CodeSystem-screening-breast-quadrant-cs.html); последняя используется через [расширение квадранта молочной железы](StructureDefinition-breast-quadrant.html), которое локализует находку. ConceptMap переводят результаты находок молочной железы, [цитологии шейки матки](ConceptMap-screening-cervical-cytology-to-snomed.html), [кольпоскопии](ConceptMap-screening-colposcopy-to-snomed.html) и [ВПЧ](ConceptMap-screening-hpv-to-snomed.html) в SNOMED CT, а собственные [роли специалистов](CodeSystem-screening-roles-cs.html) программы - в [национальные роли](ConceptMap-screening-roles-to-national.html).

#### Листок нетрудоспособности

Страница [листок нетрудоспособности](sick-leave.html) описывает, как представляется листок нетрудоспособности. [Sick Leave CarePlan](StructureDefinition-sick-leave-careplan.html) - это сам случай, [Sick Leave Observation](StructureDefinition-sick-leave-observation.html) содержит атрибуты, которые не помещаются в CarePlan, а [Sick Leave RelatedPerson](StructureDefinition-sick-leave-related-person.html) вместе с [расширением даты рождения](StructureDefinition-relatedperson-birthdate.html) охватывает листки, выданные по уходу за членом семьи. Расширения фиксируют [статус рабочего процесса](StructureDefinition-care-for-workflow-status.html) и его [историю с периодами действия](StructureDefinition-care-for-status-history.html), [тип использования диагноза](StructureDefinition-care-for-diagnosis-use.html) и [связанное лицо](StructureDefinition-care-for-related-person.html), по уходу за которым выдан листок.

Сопутствующая терминология охватывает [категорию](CodeSystem-sick-leave-category-cs.html) листка (обычный, по уходу за ребёнком, для обучающихся, при выдаче в состоянии опьянения), [компоненты наблюдения](CodeSystem-sick-leave-component-cs.html), которые фиксирует случай, его [заключения](CodeSystem-conclusions-cs.html), включая определение группы инвалидности, [причину](CodeSystem-care-plan-reason-cs.html) случая, [городское или сельское](CodeSystem-care-plan-belonging-cs.html) проживание пациента, [локальные статусы](CodeSystem-care-plan-status-local-cs.html), через которые проходит случай, [нарушения режима](CodeSystem-regimen-violation-cs.html), [место происшествия](CodeSystem-place-of-incident-cs.html), [промежуток между наступлением случая и обращением](CodeSystem-disease-injury-delay-cs.html), [степень родства](CodeSystem-relation-degree-cs.html) при уходе за членом семьи и [локальные классы визита](CodeSystem-encounter-class-local-cs.html). Для номеров листков есть отдельная [система именования](NamingSystem-sick-leave-number-system.html).

#### Терминология

Девять кодовых систем являются дополнениями (supplements): они добавляют узбекские и русские обозначения к кодам, определённым в другом месте, а не вводят новые понятия. Они дополняют SNOMED CT для [локализаций при туберкулёзе](CodeSystem-dhis-body-site-cs.html), [локализаций при скрининге](CodeSystem-screening-body-site-cs.html), [диагностических процедур](CodeSystem-screening-diagnostic-procedure-cs.html), [кодов наблюдений скрининга](CodeSystem-screening-observation-codes-cs.html), [типов наблюдений](CodeSystem-screening-observation-type-cs.html) и находок молочной железы; LOINC для [лабораторных исследований](CodeSystem-screening-laboratory-cs.html); v3-ActCode для [класса визита](CodeSystem-encounter-class-official-cs.html); и коды статуса запроса FHIR для [статуса плана ухода](CodeSystem-care-plan-status-official-cs.html).

Дополнения к SNOMED CT - временное решение. Ведётся полноценный перевод SNOMED CT на узбекский язык, и после его появления эти дополнения будут заменены им.

Диагнозы, не ограниченные более узким списком, привязаны к [полному набору значений МКБ-10](ValueSet-icd-10-vs.html). Кодовая система [локальных кодов наблюдений](CodeSystem-local-observation-code.html) содержит единственное понятие - количество предыдущих госпитализаций, - которого нет ни в одном стандарте.

#### Примеры

В каждом разделе есть реалистичные примеры: четыре документа-Bundle, а также пациенты, специалисты, организации, визиты, наблюдения, направления, образцы и заключения, на которые они ссылаются. Включены два примера опросников: [шаблон сбора жалоб](Questionnaire-screening-intake-template.html) для гинекологов с примером ответа и [опросник по лечению гепатитов B и C](Questionnaire-hepatitis-questionnaire.html).
