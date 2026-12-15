<style>
/* Even, full-width mapping tables (sections vary in column count). */
.col-12 table { table-layout: fixed; width: 100%; }
.col-12 th, .col-12 td { overflow-wrap: anywhere; word-break: break-word; vertical-align: top; }
</style>

> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Ushbu sahifada davlat hisobidan davolanishga yo'llanma va uni tasdiqlash jarayoni FHIR resurslari sifatida qanday ifodalanishi tavsiflangan.

### Umumiy ma'lumot {#overview}

Orders davlat hisobidan davolanishga yo'llanmalarni hamda yo'llanma bergan shifokordan kasalxonaga yotqizish va chiqarishgacha bo'lgan tasdiqlash bosqichlarini qamrab oladi va davlat tibbiy sug'urtasi tizimida yo'llanma berish tartibiga (Vazirlar Mahkamasining 04.11.2025 yildagi 694-son qaroriga 1-ilova) asoslanadi. Ma'lumotlar DHP ga alohida, atomar FHIR resurslari sifatida qo'shiladi. Resurslar har bir bo'limda havola berilgan Orders profillariga, qolgan hollarda esa [UZ Core](https://dhp.uz/fhir/core/en/artifacts.html) profillariga mos keladi.

Yo'llanmada maqsad, u yo'naltirilgan klinik mutaxassislik, tashxis va davolanish davlat hisobidan moliyalashtiriladigan huquqiy asoslar ko'rsatiladi. Standart tushuncha mavjud bo'lsa, u bevosita qo'llaniladi: yo'llanma kodi va mutaxassislik uchun SNOMED CT, tashxis uchun ICD-10, davolash asosi parametri va chiqish epikrizi bo'limlari uchun LOINC. Yo'llanma maqsadi, SBDL mezonlari va davolash asoslari, tasdiqlash biznes-holatlari va ularning sabablari hamda moliyalashtirish qarorlari O'zbekiston tartibiga xos bo'lib, o'zbek, rus va ingliz tillaridagi nomlari bilan mahalliy kodlardan foydalanadi. Quyidagi har bir bo'limda boshqaruvchi profil, aniq resurs misoli va kod saqlaydigan har bir maydon uchun ma'lumotnoma va misol kodi jadvali keltirilgan.

Odatdagi yozuv quyidagilarni bog'laydi: [yo'llanmaning](#making-a-referral) o'zi, uni tasdiqlovchi [imtiyoz](#recording-the-benefit), har bir bosqich uchun bitta [tasdiqlash vazifasi](#tracking-approval) va bemor kasalxonadan chiqarilganda yoziladigan [chiqish epikrizi](#discharge-summary). Barcha resurslar bir xil [bemorni](#supporting-resources) ko'rsatadi.

<div>{% include orders-model-uz.svg %}</div><br clear="all"/>

### Yo'llanma rasmiylashtirish (ServiceRequest) {#making-a-referral}

Davlat hisobidan diagnostika yoki davolanishga yo'llanma. Bitta ServiceRequest `category` da yo'llanma maqsadi va mutaxassislikni, `reason` ning alohida takrorlarida ICD-10 tashxisi va SBDL mezonini, buyurtma tafsiloti parametrida esa davolash asosini saqlaydi.

Profil: [OrdersServiceRequest](StructureDefinition-orders-servicerequest.html)

Misol: [example-orders-hospitalization-referral](ServiceRequest-example-orders-hospitalization-referral.html)

| Qayd etiladigan ma'lumot | Ma'lumotnoma | Misol kodi | Qayerda saqlanadi |
| :--- | :--- | :--- | :--- |
| Yo'llanma identifikatori | - | `urn:uuid:90cae480-b963-469d-a2d0-5c5af6b00318` (mavjud bo'lsa, `system` va `value` ikkalasi ham majburiy) | `identifier` |
| Holat | [ServiceRequestStatusVS](https://dhp.uz/fhir/core/ValueSet-service-request-status-vs.html) | `active` | `status` |
| Niyat | [RequestIntentVS](https://dhp.uz/fhir/core/ValueSet-request-intent-vs.html) | `order` | `intent` |
| Xizmat toifasi | [ServiceRequestCategoriesVS](https://dhp.uz/fhir/core/ValueSet-service-request-categories-vs.html) | `SNOMED CT#32485007` (Admission to hospital) | `category[dhpCategory]` |
| Yo'llanma maqsadi | [OrdersServiceRequestReferralPurposeVS](ValueSet-orders-service-request-referral-purpose-vs.html) | `orders-service-request-referral-purpose-cs#purpose-0001-0003` (Davolash) | `category[referralPurpose]` |
| Mutaxassislik | [OrdersServiceRequestSpecialtyVS](ValueSet-orders-service-request-specialty-vs.html) | `SNOMED CT#394612005` (Urology) | `category[specialty]` |
| So'ralayotgan xizmat | [ServiceRequestCodeVS](https://dhp.uz/fhir/core/ValueSet-service-request-code-vs.html), qo'shimcha ravishda [OrdersServiceRequestCodeVS](ValueSet-orders-service-request-code-vs.html) | `SNOMED CT#310449005` (Referral to hospital) | `code` |
| Ustuvorlik | [RequestPriorityVS](https://dhp.uz/fhir/core/ValueSet-request-priority-vs.html) | `routine` | `priority` |
| Tashxis (ICD-10) | [ConditionCodeVS](https://dhp.uz/fhir/core/ValueSet-condition-code-vs.html) | `ICD-10#N20.0` | `reason[icd10]` |
| SBDL mezoni | [OrdersSBDLVS](ValueSet-orders-sbdl-vs.html) | `orders-sbdl-cs#SBDL-000001-0` (Buyrakning yagona toshi (asoratsiz kechishi)) | `reason[sbdl]` |
| Davolash asosi | [OrdersServiceRequestBasisVS](ValueSet-orders-service-request-basis-vs.html) | `orders-service-request-basis-cs#basis-0001-00001` (Buyrakning yagona toshi (asoratsiz kechishi)) | `orderDetail.parameter[basis].valueCodeableConcept`, `code` `LOINC#86947-9` sifatida qat'iy belgilangan |
| To'lov turi | [PaymentTypeVS](https://dhp.uz/fhir/core/ValueSet-payment-type-vs.html) | `payment-type-cs#paytype-0001-0004` (Davlat tarifi) | `extension[paymentType]` |
| Moliyalashtirish qarori | [OrdersFundingResolutionVS](ValueSet-orders-funding-resolution-vs.html) | `orders-funding-resolution-cs#paytype-0001-0006` (5199-sonli qaror) | `extension[fundingResolution]` |
| So'ralgan davr | - | `2026-03-10` dan `2026-03-31` gacha | `occurrencePeriod` |
| Rasmiylashtirilgan sana | - | `2026-03-05T13:00:00+05:00` | `authoredOn` |
| Yo'llanma bergan shifokor | - | [PractitionerRole](#supporting-resources) ga havola | `requester` |
| Qabul qiluvchi xizmat | - | [HealthcareService](#supporting-resources) ga havola | `performer` |
| Bemor | - | [Patient](#supporting-resources) ga havola | `subject` |
| Imtiyoz | - | [Observation](#recording-the-benefit) ga havola | `supportingInfo` |

ICD-10 tashxisi va SBDL mezoni `reason` ning alohida takrorlari sifatida beriladi, chunki UZ Core `reason[icd10]` dagi har bir kodlash tizimini ICD-10 sifatida qat'iy belgilaydi va SBDL kodlashi bu bo'lakda turishi mumkin emas. SBDL mezoni va davolash asosi faqat tegishli tashxis bo'yicha davlat hisobidan davolanishga taalluqli, boshqa hollarda ular ko'rsatilmaydi.

`extension[paymentType]` UZ Core dan meros qolgan to'lov turini saqlaydi. 5199 va 311-sonli qarorlar qo'shimcha huquqiy moliyalashtirish asoslari bo'lib, [OrdersFundingResolution](StructureDefinition-orders-funding-resolution.html) kengaytmasida beriladi, shuning uchun UZ Core to'lov turlari kod tizimi kengaytirilmaydi.

Mutaxassislik SNOMED CT da ekvivalent tushuncha bo'lsa SNOMED CT bilan, SNOMED CT da ekvivalent bo'lmasa, faqat kengroq, torroq yoki bog'liq tushuncha bo'lsa (masalan, ftiziatriya yoki gemodializ) [OrdersServiceRequestSpecialtyCS](CodeSystem-orders-service-request-specialty-cs.html) dagi mahalliy kod bilan kodlanadi. [OrdersServiceRequestSpecialtyToSNOMEDCM](ConceptMap-orders-service-request-specialty-to-snomed-cm.html) har bir mahalliy mutaxassislik kodini SNOMED CT ga moslaydi, shuning uchun ekvivalentlari SNOMED CT kodlari bilan yuboriladi.

### Tasdiqlash bosqichlarini kuzatish (Task) {#tracking-approval}

Tasdiqlash zanjirining har bir bosqichi alohida Task hisoblanadi. Har bir Task tasdiqlanayotgan yo'llanmaga `basedOn` va `focus` orqali, yo'llanmani unga topshirgan bosqichga esa `partOf` orqali havola qiladi. Bosqich `code` bilan, uning natijasi `businessStatus` bilan, qaytarish yoki rad etish sababi esa `statusReason` bilan aniqlanadi.

Profil: [OrdersReferralApprovalTask](StructureDefinition-orders-referral-approval-task.html)

Misol: [example-orders-task-specialist-returned](Task-example-orders-task-specialist-returned.html)

| Qayd etiladigan ma'lumot | Ma'lumotnoma | Misol kodi | Qayerda saqlanadi |
| :--- | :--- | :--- | :--- |
| Vazifa identifikatori | - | mavjud bo'lsa, `system` va `value` ikkalasi ham majburiy | `identifier` |
| Tasdiqlash bosqichi | [TaskCodesVS](https://dhp.uz/fhir/core/ValueSet-task-codes-vs.html) | `task-codes-cs#approve-specialist` (Mutaxassisning roziligi) | `code` |
| Tasdiqlanayotgan yo'llanma | - | [OrdersServiceRequest](#making-a-referral) ga havola | `basedOn` va `focus` (ikkalasi ham majburiy, bir xil yo'llanma) |
| Yo'llanmani topshirgan bosqich | - | [OrdersReferralApprovalTask](#tracking-approval) ga havola | `partOf` |
| Holat | [TaskStatusVS](https://dhp.uz/fhir/core/ValueSet-task-status-vs.html) | `completed` | `status` |
| Biznes-holat | [OrdersTaskBusinessStatusVS](ValueSet-orders-task-business-status-vs.html) | `orders-task-business-status-cs#bstatus-0001-00001` (Qayta ishlash uchun qaytarildi) | `businessStatus` |
| Holat sababi | [OrdersTaskStatusReasonVS](ValueSet-orders-task-status-reason-vs.html) | `orders-task-status-reason-cs#reason-0001-00005` (Qo'shimcha tekshiruvlar talab etiladi) | `statusReason` |
| Izoh | - | `Buyrak va siydik yo'llarining UTT natijasi biriktirilmagan` | `note.text` |
| Niyat | [TaskIntentVS](https://dhp.uz/fhir/core/ValueSet-task-intent-vs.html) | `order` | `intent` |
| Bemor | - | [Patient](#supporting-resources) ga havola | `for` |
| Mas'ul tashkilot | - | [Organization](#supporting-resources) (yoki PractitionerRole) ga havola | `owner` |
| Bosqichni bajargan shifokor | - | [PractitionerRole](#supporting-resources) ga havola | `performer.actor` |
| So'rov yuborgan tashkilot | - | [Organization](#supporting-resources) ga havola | `requester` |
| Bosqich topshirilgan tashkilot | - | [Organization](#supporting-resources) ga havola | `requestedPerformer` |
| Muddat | - | `2026-03-05T14:00:00+05:00` dan `2026-03-07T18:00:00+05:00` gacha | `requestedPeriod` |
| Haqiqiy bajarilish | - | `2026-03-06T10:15:00+05:00` dan `2026-03-06T11:00:00+05:00` gacha | `executionPeriod` |
| Yaratilgan sana | - | `2026-03-05T14:00:00+05:00` | `authoredOn` |

Profil UZ Core yo'llanmani tasdiqlash vazifasidan emas, balki FHIR Task dan meros oladi, chunki UZ Core `businessStatus` ni Orders bosqichlari bo'lmagan majburiy ma'lumotnomaga bog'laydi. U UZ Core vazifa kodlari, holat, niyat va havola cheklovlarini saqlaydi hamda `businessStatus` ni UZ Core biznes-holatlari va Orders kodlariga bog'laydi. Task `requestedPeriod.end` dan keyin ham yakunlanmagan bo'lsa, `businessStatus` da `task-business-status-cs#overdue` (Muddati o'tgan) kodini ko'rsating; u bo'lmasa, profil ogohlantirish beradi.

#### Tasdiqlash bosqichlari {#approval-steps}

Misollar bitta yo'llanmani barcha bosqichlardan o'tkazadi. Har bir bosqich yo'llanmani keyingisiga uzatadigan biznes-holat bilan yakunlanadi:

| Bosqich | `code` | Bosqich yakunidagi `businessStatus` | Misol |
| :--- | :--- | :--- | :--- |
| Oilaviy shifokor tasdiqlaydi | `approve-family-doctor` | `task-business-status-cs#confirmed` (Tasdiqlangan) | [example-orders-task-family-doctor](Task-example-orders-task-family-doctor.html) |
| Mutaxassis yo'llanmani qaytaradi | `approve-specialist` | `bstatus-0001-00001` (Qayta ishlash uchun qaytarildi), `statusReason` bilan | [example-orders-task-specialist-returned](Task-example-orders-task-specialist-returned.html) |
| Mutaxassis tuzatilgan yo'llanmani tasdiqlaydi | `approve-specialist` | `bstatus-0001-00002` (So'rov viloyat komissiyasiga yuborildi) | [example-orders-task-specialist](Task-example-orders-task-specialist.html) |
| Viloyat komissiyasi tasdiqlaydi | `approve-regional-commission` | `bstatus-0001-00003` (So'rov respublika komissiyasiga yuborildi) | [example-orders-task-regional-commission](Task-example-orders-task-regional-commission.html) |
| Respublika komissiyasi tasdiqlaydi | `approve-national-commission` | `bstatus-0001-00004` (Tibbiyot muassasasini tanlash kutilmoqda) | [example-orders-task-national-commission](Task-example-orders-task-national-commission.html) |
| Qabul qiluvchi klinika yotqizadi va chiqaradi | `approve-hospitalization` | jarayonda `bstatus-0001-00005` dan `bstatus-0001-00007` gacha, so'ng `bstatus-0001-00009` (Kasalxonadan chiqarilgan) yoki `bstatus-0001-00008` (Davolanishdan bosh tortish) | [example-orders-task-hospitalization](Task-example-orders-task-hospitalization.html) |

`reason-0001-00001` dan `reason-0001-00006` gacha bo'lgan holat sabablari yo'llanma nima uchun qayta ishlashga qaytarilganini, `reason-0001-00007` dan `reason-0001-00011` gacha bo'lganlari esa bemor nima uchun davolanishdan bosh tortgani yoki uni ola olmasligini tushuntiradi.

### Imtiyozni qayd etish (Observation) {#recording-the-benefit}

Bemorga davlat hisobidan davolanish huquqini beradigan imtiyoz UZ Core ijtimoiy-iqtisodiy kuzatuvi sifatida qayd etiladi va yo'llanmaning `supportingInfo` maydonidan havola qilinadi.

Profil: [UZCoreSocioeconomicObservation](https://dhp.uz/fhir/core/StructureDefinition-uz-core-socioeconomic-observation.html)

Misol: [example-orders-nodira-benefits](Observation-example-orders-nodira-benefits.html)

| Qayd etiladigan ma'lumot | Ma'lumotnoma | Misol kodi | Qayerda saqlanadi |
| :--- | :--- | :--- | :--- |
| Kuzatuv kodi | [SocioeconomicObservationCodesVS](https://dhp.uz/fhir/core/ValueSet-socioeconomic-observation-codes-vs.html) | `SNOMED CT#1303306008` (Eligible for benefit) | `code` |
| Imtiyoz | [BenefitsVS](https://dhp.uz/fhir/core/ValueSet-benefits-vs.html) | `benefits-cs#regis0004.00009` ("Ijtimoiy himoya yagona reyestri" axborot tizimi orqali kam ta'minlangan deb e'tirof etilgan oilalarning a'zolari) | `valueCodeableConcept` |
| Qayd etilgan sana | - | `2026-03-05` | `effectiveDateTime` |
| Bemor | - | [Patient](#supporting-resources) ga havola | `subject` |

### Chiqish epikrizini yozish (Composition) {#discharge-summary}

Bemor kasalxonadan chiqarilganda qabul qiluvchi klinika chiqish epikrizini UZ Core Composition sifatida yozadi. Uning bo'limlari LOINC da ekvivalent bo'lsa LOINC bilan, boshqa hollarda mahalliy kodlar bilan kodlanadi.

Profil: [UZCoreComposition](https://dhp.uz/fhir/core/StructureDefinition-uz-core-composition.html)

Misol: [example-orders-discharge-summary](Composition-example-orders-discharge-summary.html)

| Qayd etiladigan ma'lumot | Ma'lumotnoma | Misol kodi | Qayerda saqlanadi |
| :--- | :--- | :--- | :--- |
| Hujjat turi | [CompositionTypeVS](https://dhp.uz/fhir/core/ValueSet-composition-type-vs.html) | `composition-type-cs#emdoc-0010-0106` (Tibbiy muassasadagi bemorning tibbiy bayonnomasidan ko‘chirma) va `LOINC#18842-5` (Discharge summary) | `type` |
| Holat | [CompositionStatusVS](https://dhp.uz/fhir/core/ValueSet-composition-status-vs.html) | `final` | `status` |
| Sarlavha | - | `Chiqish epikrizi` | `title` |
| Sana | - | `2026-03-24T12:00:00+05:00` | `date` |
| Muallif | - | [PractitionerRole](#supporting-resources) ga havola | `author` |
| Bemor | - | [Patient](#supporting-resources) ga havola | `subject` |
| Bo'lim | [OrdersDischargeSummarySectionVS](ValueSet-orders-discharge-summary-section-vs.html) | `LOINC#10154-3` (Chief complaint Narrative - Reported), `orders-discharge-summary-section-cs#epicris-0001-00002` (Hayot anamnezi (Anamnesis vitae)) | `section.code` |
| Bo'lim matni | - | narrativ | `section.text` |

UZ Core `section.code` ga faqat namunaviy bog'lash beradi, shuning uchun OrdersDischargeSummarySectionVS kutilgan bo'limlarni sanab o'tadi, lekin tekshirilmaydi.

### Yordamchi resurslar {#supporting-resources}

Bu resurslar yuqoridagi yozuvlar tomonidan havola qilinadi.

| Resurs | Qanday havola qilinadi | Misol | Rol |
| :--- | :--- | :--- | :--- |
| Patient | [UZCorePatient](https://dhp.uz/fhir/core/StructureDefinition-uz-core-patient.html) | [example-orders-patient](Patient-example-orders-patient.html) | Davolanishga yo'naltirilgan bemor (`subject`, `for`) |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/StructureDefinition-uz-core-organization.html) | [example-orders-clinic](Organization-example-orders-clinic.html) | Yo'llanma bergan poliklinika (har bir Task dagi `requester`, oilaviy shifokor bosqichining `owner` i) |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/StructureDefinition-uz-core-organization.html) | [example-orders-hospital](Organization-example-orders-hospital.html) | Qabul qiluvchi kasalxona (mutaxassis va kasalxonaga yotqizish bosqichlarining `owner` va `requestedPerformer` i) |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/StructureDefinition-uz-core-organization.html) | [example-orders-regional-commission](Organization-example-orders-regional-commission.html) | Viloyat komissiyasi (o'z bosqichining `owner` va `requestedPerformer` i) |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/StructureDefinition-uz-core-organization.html) | [example-orders-national-commission](Organization-example-orders-national-commission.html) | Respublika komissiyasi (o'z bosqichining `owner` va `requestedPerformer` i) |
| HealthcareService | [UZCoreHealthcareService](https://dhp.uz/fhir/core/StructureDefinition-uz-core-healthcareservice.html) | [example-orders-urology-service](HealthcareService-example-orders-urology-service.html) | Yo'llanma yo'naltirilgan xizmat (`performer`) |
| PractitionerRole | [UZCorePractitionerRole](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner-role.html) | [example-orders-family-doctor-role](PractitionerRole-example-orders-family-doctor-role.html) | Yo'llanma bergan oilaviy shifokor (yo'llanmadagi `requester`) |
| PractitionerRole | [UZCorePractitionerRole](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner-role.html) | [example-orders-specialist-role](PractitionerRole-example-orders-specialist-role.html) | Qabul qiluvchi kasalxona urologi (`performer.actor`, `author`) |
| Practitioner | [UZCorePractitioner](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner.html) | [example-orders-practitioner](Practitioner-example-orders-practitioner.html) | Oilaviy shifokor (oilaviy shifokor rolining `practitioner` i) |
| Practitioner | [UZCorePractitioner](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner.html) | [example-orders-urologist](Practitioner-example-orders-urologist.html) | Urolog (mutaxassis rolining `practitioner` i) |
