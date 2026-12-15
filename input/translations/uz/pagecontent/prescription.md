<style>
/* Even, full-width mapping tables (sections vary in column count). */
.col-12 table { table-layout: fixed; width: 100%; }
.col-12 th, .col-12 td { overflow-wrap: anywhere; word-break: break-word; vertical-align: top; }
</style>

> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Ushbu sahifada DMED elektron retseptlari, ular bo'yicha dori berish va dori yuborish FHIR resurslari sifatida qanday ifodalanishi tavsiflangan.

### Umumiy ma'lumot {#overview}

Prescription DMED da yozilgan oddiy va remburslanadigan retseptlarni, remburslanadigan retseptlarni tekshiruvchi tomonidan tasdiqlashni, dorixonada dori berishni va davolash kursi davomida tibbiyot xodimlari tomonidan dori yuborishni qamrab oladi. Remburslanadigan retseptlar Davlat tibbiy sug'urta jamg'armasi dasturi bilan qoplanadi, u ruxsat etilgan tashxislar, dorilar, miqdor va muddat cheklovlarini belgilaydi. Jarayonni DMED olib boradi va har bir resursni imzolangandan keyin DHP ga yuboradi; ma'lumotlar alohida, atomar FHIR resurslari sifatida qo'shiladi. Resurslar har bir bo'limda havola berilgan Prescription profillariga, qolgan hollarda esa [UZ Core](https://dhp.uz/fhir/core/en/artifacts.html) profillariga mos keladi.

Standart tushuncha mavjud bo'lsa, u bevosita qo'llaniladi: dori uchun UZ Core XPN kod tizimi, u bo'lmasa WHO ATC, yuborish yo'llari va bekor qilish sabablari uchun SNOMED CT, tashxis uchun ICD-10 va muddatlar uchun UCUM. DMED retsept turlari va holatlari, yuborish yo'llari, dori shakllari, XPN, qabul qilish vaqti, chastota davrlari va bekor qilish sabablari uchun o'z kodlaridan foydalanadi; DMED ularni o'zgarishsiz yuboradi, [ConceptMap](#terminology) lar esa ularni standart kodlarga o'tkazadi. Prescription ga xos xatolar o'zbek, rus va ingliz tillaridagi nomlari bilan mahalliy kodlardan foydalanadi. Quyidagi har bir bo'limda boshqaruvchi profil, aniq resurs misoli va kod saqlaydigan har bir maydon uchun ma'lumotnoma va misol kodi jadvali keltirilgan.

Odatdagi yozuv quyidagilarni bog'laydi: [retsept](#writing-a-prescription) va unda buyurilgan [dori](#choosing-the-medicine), retseptning [imzosi](#signing-the-prescription), dorixonadagi har bir topshirish uchun bitta [dori berish](#dispensing-the-medicine) va uning [sotuv summasi](#recording-the-sale-amount), shuningdek retseptlardan mustaqil ravishda davolash kursidagi [dori yuborishlar](#administering-the-medicine). Barcha resurslar bir xil [bemorni](#supporting-resources) ko'rsatadi.

<div>{% include prescription-model-uz.svg %}</div><br clear="all"/>

### Retsept yozish (MedicationRequest) {#writing-a-prescription}

Bitta MedicationRequest - bitta buyurilgan dori. DMED uni shifokor imzolagandan keyin yuboradi; imzolanmagan retsept yuborilmaydi, shuning uchun `draft` ishlatilmaydi. Oddiy retsept (raqam prefiksi `A`) imzolangandan keyin dorixonalarga ochiq bo'ladi; remburslanadigan retsept (prefiks `R`) tekshiruvchi tasdiqlaguncha dorixonalardan yashirin qoladi.

Profil: [PrescriptionMedicationRequest](StructureDefinition-prescription-medicationrequest.html)

Misol: [example-ordinary-prescription](MedicationRequest-example-ordinary-prescription.html), [example-reimbursement-prescription](MedicationRequest-example-reimbursement-prescription.html)

| Qayd etiladigan ma'lumot | Ma'lumotnoma | Misol kodi | Qayerda saqlanadi |
| :--- | :--- | :--- | :--- |
| Retsept raqami | - | `A00012076` (majburiy) | `identifier[dmedPrescription]` |
| Retsept UUID | - | `8fe0325e-79bb-4f0c-9e8a-3f47523578d1` | `identifier[dmedPrescriptionUUID]` |
| Holat | [MedicationRequestStatusVS](https://dhp.uz/fhir/core/ValueSet-medicationrequest-status-vs.html) | `active` | `status` |
| Holat sababi | [MedicationRequestStatusReasonVS](https://dhp.uz/fhir/core/ValueSet-medicationrequest-status-reason-vs.html) | `SNOMED CT#438833006` (Dori vositasini qo'llash qarshi ko'rsatilgan), [example-prescription-cancelled](MedicationRequest-example-prescription-cancelled.html) dan | `statusReason` |
| Holat o'zgargan vaqt | - | `2026-09-18T09:10:00+05:00` | `statusChanged` |
| Maqsad | [MedicationRequestIntentVS](https://dhp.uz/fhir/core/ValueSet-medicationrequest-intent-vs.html) | `order` (belgilangan) | `intent` |
| Yordam ko'rsatish sharoiti | [MedicationRequestAdminLocationVS](https://dhp.uz/fhir/core/ValueSet-medicationrequest-admin-location-vs.html) | `medicationrequest-admin-location#outpatient` (ambulatoriya) (majburiy) | `category` |
| Remburslash | - | `medication-request-order-type-cs#rembr-0001-00001` (Rembursatsiyali buyurtma), [example-reimbursement-prescription](MedicationRequest-example-reimbursement-prescription.html) dan | `category` |
| Dori | - | [Medication](#choosing-the-medicine) ga havola | `medication.reference` |
| Bemor | - | [Patient](#supporting-resources) ga havola | `subject` |
| Qabul | - | [Encounter](#supporting-resources) ga havola | `encounter` |
| Yozilgan sana | - | `2026-09-17T09:00:00+05:00` | `authoredOn` |
| Retsept yozgan shifokor | - | [PractitionerRole](#supporting-resources) ga havola | `requester` |
| Tashxis | [ConditionCodeVS](https://dhp.uz/fhir/core/ValueSet-condition-code-vs.html) | `ICD-10#M17.9` (Gonartroz, aniqlanmagan) va [Condition](#supporting-resources) ga havola | `reason` |
| Dorini oluvchi shaxs | - | RelatedPerson yoki PractitionerRole ga havola | `extension[trustee]` |
| Kurs sanalari | - | `2026-09-17` dan `2026-10-16` gacha | `effectiveDosePeriod` |
| Davr ichidagi qabullar | - | `1` da `3` | `dosageInstruction.timing.repeat.frequency`, `period` |
| Chastota davri | [UnitsOfTime](https://hl7.org/fhir/R5/valueset-units-of-time.html) | `d` | `dosageInstruction.timing.repeat.periodUnit` |
| Kurs davomiyligi | - | `30` `d` (UCUM) | `dosageInstruction.timing.repeat.boundsDuration` |
| Qabul qilish vaqti | [EventTimingVS](https://dhp.uz/fhir/core/ValueSet-event-timing-vs.html) | - | `dosageInstruction.timing.repeat.when` |
| Yuborish yo'li | [RouteCodeVS](https://dhp.uz/fhir/core/ValueSet-route-code-vs.html) | `SNOMED CT#26643006` (Yutish, og'iz orqali) | `dosageInstruction.route` |
| Usul | [DMEDPrescriptionRouteVS](ValueSet-dmed-prescription-route-vs.html) | - | `dosageInstruction.method` |
| Doza | [MedicationTotalVolumeUnitsVS](https://dhp.uz/fhir/core/ValueSet-medication-total-volume-units-vs.html) | `1` `medication-total-volume-local-units-cs#piece` (dona) | `dosageInstruction.doseAndRate.doseQuantity` |
| Bemor uchun ko'rsatma | - | `Take one tablet three times a day for 30 days.` | `dosageInstruction.patientInstruction` |
| Umumiy miqdor | [MedicationTotalVolumeUnitsVS](https://dhp.uz/fhir/core/ValueSet-medication-total-volume-units-vs.html) | `90` `piece` | `dispenseRequest.quantity` |
| Ta'minlash muddati | - | `30` `d` (UCUM, ko'pi bilan 90 kun) | `dispenseRequest.expectedSupplyDuration` |
| Amal qilish muddati | - | `2026-09-17` dan `2026-12-15` gacha | `dispenseRequest.validityPeriod` |
| Remburslash qarori | - | ClaimResponse ga havola | `insurance` |

Remburslanadigan retseptda `reason` bo'lishi shart. Har qanday retseptning ta'minlash muddati 90 kundan oshmaydi, kurs davomiyligi (`boundsDuration`) va kurs sanalari (`effectiveDosePeriod`) retseptning amal qilish muddatidan (`dispenseRequest.validityPeriod`) alohida saqlanadi. Doza va miqdorlar UZ Core "dona" birligida ko'rsatiladi; qadoq kodlari miqdor emas.

Yuborish yo'li [DMED yuborish yo'li](ConceptMap-dmed-prescription-route-to-fhir-route.html) ConceptMap idan olinadi. Beshta DMED yo'li yuborish yo'lini emas, usulni nomlaydi, masalan Инстилляция yoki Капельно; ular uchun `route` to'ldirilmaydi va DMED kodi `method` ga yoziladi. Har bir dozalash ko'rsatmasida yo yuborish yo'li, yo usul bo'ladi. Qabul qilish vaqti [DMED qabul qilish vaqti](ConceptMap-dmed-prescription-receive-mode-to-event-timing.html) ConceptMap idan olinadi va bemor dorini istalgan vaqtda qabul qilishi mumkin bo'lsa to'ldirilmaydi.

trustee kengaytmasi - UZ Core [trustee](https://dhp.uz/fhir/core/StructureDefinition-trustee.html). Qarindosh - UZ Core RelatedPerson; patronaj hamshirasi - UZ Core PractitionerRole. DMED bemorga beradigan himoya kodi hech qachon DHP ga yuborilmaydi.

Retseptni uzaytirish yangi raqamli yangi retsept yaratadi. DMED avvalgi retsept bilan bog'lanishni saqlamaydi, shuning uchun `priorPrescription` va `basedOn` to'ldirilmaydi, [example-prescription-renewed](MedicationRequest-example-prescription-renewed.html) dagi kabi.

MedicationRequest ni faqat Prescription integratsiyasi yozadi. Reimbursement integratsiyasi remburslanadigan retsept imzolangandan keyin uning uchun Claim yaratadi va qarorini ClaimResponse da qayd etadi; so'ngra Prescription ClaimResponse ni `insurance` ga qo'shadi. Retseptning `validityPeriod` i DMED amal qilish muddati bo'lib qoladi, moliyalashtirish oynasi esa `ClaimResponse.preAuthPeriod`, moliyalashtirishni rad etish retsept holatini o'zgartirmaydi.

#### Retsept holatlari {#prescription-statuses}

DMED retsept, tasdiqlash va dori berish holatlarini bitta holatda saqlaydi. [DMED retsept holati](ConceptMap-dmed-prescription-status-to-medication-request-status.html) ConceptMap i har biri uchun MedicationRequest holatini beradi:

| DMED holati | `status` | Misol |
| :--- | :--- | :--- |
| Imzolanmagan | yuborilmaydi | - |
| Berilmagan | `active` | [example-ordinary-prescription](MedicationRequest-example-ordinary-prescription.html) |
| Tasdiqlashni kutmoqda | `active` | [example-reimbursement-prescription](MedicationRequest-example-reimbursement-prescription.html) |
| Qayta ishlash so'ralgan | `on-hold`, tekshiruvchining izohi `statusReason.text` da | [example-prescription-on-hold](MedicationRequest-example-prescription-on-hold.html) |
| Tasdiqlangan | `active` | - |
| Qisman berilgan | `active` | - |
| Berilgan | `completed` | - |
| Muddati o'tgan | `ended` | - |
| Bekor qilingan | `cancelled`, sababi `statusReason` da; muddati o'tgani uchun DMED bekor qilgan bo'lsa `ended` | [example-prescription-cancelled](MedicationRequest-example-prescription-cancelled.html) |

[DMED bekor qilish sababi](ConceptMap-dmed-prescription-cancellation-reason-to-status-reason.html) ConceptMap i SNOMED CT sababini beradi; retseptni rad etgan farmatsevt sababni faqat matn bilan ko'rsatadi. Imzolangan retseptni keyinchalik tahrirlash bir xil raqamni saqlaydi va o'sha resursning yangi versiyasi hisoblanadi.

### Dorini tanlash (Medication) {#choosing-the-medicine}

Retsept dorisi - DMED da tanlangan Farmatsevtika qo'mitasi reyestri mahsuloti. Dori berish topshirilgan partiyaning alohida Medication iga havola qiladi, u ushbu partiyaning barcha dori berishlari uchun umumiy, dori yuborish esa u olingan bo'lim ombori pozitsiyasiga havola qiladi.

Profil: [PrescriptionMedication](StructureDefinition-prescription-medication.html)

Misol: [example-prescription-medication](Medication-example-prescription-medication.html)

| Qayd etiladigan ma'lumot | Ma'lumotnoma | Misol kodi | Qayerda saqlanadi |
| :--- | :--- | :--- | :--- |
| DMED savdo nomi | - | `48210` | `identifier[dmedMedication]` |
| Reyestr qadoq guruhi | - | `102345` | `identifier[uzpharmBoxGroupID]` |
| GTIN | - | `09506000134352`, [example-prescription-medication-batch](Medication-example-prescription-medication-batch.html) dan | `identifier[globalTradeItemID]` |
| Bo'lim ombori pozitsiyasi | - | `222`, [example-prescription-course-medication](Medication-example-prescription-course-medication.html) dan | `https://dhp.uz/fhir/core/sid/prd/uz/dmed-treatment-item` tizimli `identifier` |
| Dori | [MedicationClassificationVS](https://dhp.uz/fhir/core/ValueSet-medication-classification-vs.html) | `inn-medication-name-cs#005325` (paratsetamol) (majburiy) | `code` |
| Holat | [MedicationStatusVS](https://dhp.uz/fhir/core/ValueSet-medication-status-vs.html) | `active` (majburiy) | `status` |
| Dori shakli | [MedicationDoseFormVS](https://dhp.uz/fhir/core/ValueSet-medication-doseform-vs.html) | `medication-doseform-cs#TAB101` (tabletkalar) (majburiy) | `doseForm` |
| Partiya raqami | - | `PCM-0926`, [example-prescription-medication-batch](Medication-example-prescription-medication-batch.html) dan | `batch.lotNumber` |
| Yaroqlilik muddati | - | `2028-08-31` | `batch.expirationDate` |

`code` - UZ Core XPN kodi yoki UZ Core da bu dori uchun XPN bo'lmasa WHO ATC kodi, [DMED XPN](ConceptMap-dmed-prescription-inn-to-medication-classification-cm.html) ConceptMap i bergani kabi. Kombinatsiyalangan mahsulot ATC kodini `code` da, har bir komponent esa o'z XPN ini `ingredient.item` da oladi. Dori shakli [DMED dori shakli](ConceptMap-dmed-prescription-dose-form-to-medication-doseform-cm.html) ConceptMap idan olinadi.

### Retseptni imzolash (Provenance) {#signing-the-prescription}

Provenance shifokorning retsept versiyasiga qo'ygan imzosini qayd etadi. U retsept imzolanganda retsept bilan birga, tahrirdan keyin imzolanganda esa yana yuboriladi; holat o'zgarishlari va tasdiqlashlar AuditEvent da qayd etiladi.

Profil: [PrescriptionProvenance](StructureDefinition-prescription-provenance.html)

Misol: [example-prescription-signature](Provenance-example-prescription-signature.html)

| Qayd etiladigan ma'lumot | Ma'lumotnoma | Misol kodi | Qayerda saqlanadi |
| :--- | :--- | :--- | :--- |
| Imzolangan retsept | - | [MedicationRequest](#writing-a-prescription) ga havola | `target` |
| Harakat | [ProvenanceActivityTypesVS](https://dhp.uz/fhir/core/ValueSet-provenance-activity-types-vs.html) | `v3-DocumentCompletion#LA` (qonuniy tasdiqlangan) | `activity` |
| Imzolangan vaqt | - | `2026-09-17T09:01:00+05:00` | `occurredDateTime` |
| Qayd etilgan | - | `2026-09-17T09:01:05+05:00` | `recorded` |
| Bemor | - | [Patient](#supporting-resources) ga havola | `patient` |
| Imzolagan shifokor | - | `provenance-participant-type#author` (Muallif) va [PractitionerRole](#supporting-resources) ga havola | `agent.type`, `agent.who` |
| Imzo | - | `urn:iso-astm:E1762-95:2013#1.2.840.10065.1.12.1.1` (Author's Signature), `application/jose` | `signature` |

Profil UZ Core Provenance dan emas, asosiy Provenance dan olingan, chunki UZ Core Provenance hali `target` da MedicationRequest ga ruxsat bermaydi. UZ Core harakat bog'lanishi saqlangan. Imzo retseptning bitta versiyasiga tegishli; keyingi tahrir yangi Provenance bilan qayta imzolanadi.

### Dori berish (MedicationDispense) {#dispensing-the-medicine}

Dorixonadagi har bir topshirish - bitta MedicationDispense. Oddiy retsept qismlarga bo'lib, butun qadoqlarga yaxlitlab berilishi mumkin; remburslanadigan retsept to'liq, butun qadoqlarda beriladi.

Profil: [PrescriptionMedicationDispense](StructureDefinition-prescription-medicationdispense.html)

Misol: [example-prescription-dispense](MedicationDispense-example-prescription-dispense.html)

| Qayd etiladigan ma'lumot | Ma'lumotnoma | Misol kodi | Qayerda saqlanadi |
| :--- | :--- | :--- | :--- |
| Dori berish identifikatori | - | `DISP-A00012076-01` (majburiy) | `identifier[dmedDispense]` |
| Qadoq markirovka kodlari | - | `010950600013435221DEMO-PACK-001` | `identifier[markingID]` |
| Holat | [MedicationDispenseStatusVS](https://dhp.uz/fhir/core/ValueSet-medicationdispense-status-vs.html) | `completed` | `status` |
| Berilmaganlik sababi | [MedicationDispenseStatusReasonVS](https://dhp.uz/fhir/core/ValueSet-medicationdispense-status-reason-vs.html) | `medicationdispense-status-reason#frr04` (Mahsulot mavjud emas), [example-prescription-dispense-declined](MedicationDispense-example-prescription-dispense-declined.html) dan | `notPerformedReason` |
| Yordam ko'rsatish sharoiti | [MedicationDispenseAdminLocationVS](https://dhp.uz/fhir/core/ValueSet-medicationdispense-admin-location-vs.html) | `medicationdispense-admin-location#outpatient` (Ambulator) | `category` |
| Topshirilgan dori | - | partiyaning [Medication](#choosing-the-medicine) iga havola | `medication.reference` |
| Bemor | - | [Patient](#supporting-resources) ga havola | `subject` |
| Farmatsevt | - | [PractitionerRole](#supporting-resources) ga havola | `performer.actor` |
| Retsept | - | [MedicationRequest](#writing-a-prescription) ga havola (majburiy) | `authorizingPrescription` |
| Miqdor | [MedicationTotalVolumeUnitsVS](https://dhp.uz/fhir/core/ValueSet-medication-total-volume-units-vs.html) | `80` `piece` | `quantity` |
| Qayd etilgan | - | `2026-09-18T10:40:00+05:00` | `recorded` |
| Topshirilgan | - | `2026-09-18T10:40:00+05:00` | `whenHandedOver` |
| Qabul qiluvchi | - | [Patient](#supporting-resources) yoki ishonchli shaxsga havola | `receiver` |

Yakunlangan dori berishda miqdor, topshirish vaqti va qabul qiluvchi bo'ladi; rad etilganida sabab bo'ladi va topshirish bo'lmaydi. Hodisani faqat dori berish identifikatori aniqlaydi: qadoq kodlari va partiya raqami dori berishlarni yangilash yoki takrorlanishini bartaraf etish uchun ishlatilmasligi kerak. DMED veb-interfeysida rasmiylashtirilgan dori berishlarda qadoq kodlari to'liq bo'lmasligi mumkin, shuning uchun dori berish kodlar yo'qligi sababli rad etilmaydi va miqdor ulardan chiqarilmaydi. Xato qayd etilgan dori berish ChargeItem i bilan birga `entered-in-error` ga o'tkaziladi va tarixi saqlanadi.

### Sotuv summasini qayd etish (ChargeItem) {#recording-the-sale-amount}

Dori berishning to'liq sotuv summasi - xuddi shu identifikatorli UZ Core ChargeItem. U Reimbursement integratsiyasi ClaimResponse da qayd etadigan remburslash imtiyozidan alohida.

Profil: [UZCoreChargeItem](https://dhp.uz/fhir/core/StructureDefinition-uz-core-chargeitem.html)

Misol: [example-prescription-dispense-charge](ChargeItem-example-prescription-dispense-charge.html)

| Qayd etiladigan ma'lumot | Ma'lumotnoma | Misol kodi | Qayerda saqlanadi |
| :--- | :--- | :--- | :--- |
| Dori berish identifikatori | - | `DISP-A00012076-01` | `identifier` |
| Holat | [ChargeItemStatusVS](https://dhp.uz/fhir/core/ValueSet-chargeitem-status-vs.html) | `billable` | `status` |
| To'lov | - | `SNOMED CT#373784005` (Dori vositasini berish) | `code` |
| Bemor | - | [Patient](#supporting-resources) ga havola | `subject` |
| Dori berish | - | [MedicationDispense](#dispensing-the-medicine) ga havola | `service` |
| Sotuv summasi | - | `base`, `32000` UZS | `totalPriceComponent` |

### Dori yuborish (MedicationAdministration) {#administering-the-medicine}

MedicationAdministration hamshira yoki boshqa xodim DMED davolash kursi davomida poliklinika yoki kasalxonada yuborgan dozani qayd etadi. U elektron retseptlarga bog'liq emas, shuning uchun `request` ishlatilmaydi. Uyda mustaqil qabul qilish qayd etilmaydi.

Profil: [PrescriptionMedicationAdministration](StructureDefinition-prescription-medicationadministration.html)

Misol: [example-prescription-administration](MedicationAdministration-example-prescription-administration.html)

| Qayd etiladigan ma'lumot | Ma'lumotnoma | Misol kodi | Qayerda saqlanadi |
| :--- | :--- | :--- | :--- |
| Dori yuborish identifikatori | - | `ADM-30814-01` (majburiy) | `identifier[dmedAdministration]` |
| Davolash kursi | - | `30814` (majburiy) | `identifier[treatmentCourse]` |
| Kurs tayinlovi | - | `30814-1` (majburiy) | `identifier[treatmentCourseOrder]` |
| Holat | [MedicationAdministrationStatusVS](https://dhp.uz/fhir/core/ValueSet-medicationadministration-status-vs.html) | `completed` | `status` |
| Yuborilmaganlik sababi | [MedicationAdministrationStatusReasonVS](https://dhp.uz/fhir/core/ValueSet-medicationadministration-status-reason-vs.html) | `Пациент отказался от процедуры` matni, [example-prescription-administration-not-done](MedicationAdministration-example-prescription-administration-not-done.html) dan | `statusReason` |
| Dori | [MedicationClassificationVS](https://dhp.uz/fhir/core/ValueSet-medication-classification-vs.html) | `inn-medication-name-cs#005325` (paratsetamol) va [Medication](#choosing-the-medicine) ga havola | `medication` |
| Davolash kursi | - | [CarePlan](#supporting-resources) ga havola | `basedOn` |
| Bemor | - | [Patient](#supporting-resources) ga havola | `subject` |
| Qabul | - | [Encounter](#supporting-resources) ga havola | `encounter` |
| Yuborilgan vaqt | - | `2026-09-18T08:00:00+05:00` (majburiy) | `occurenceDateTime` |
| Qayd etilgan | - | `2026-09-18T08:01:00+05:00` | `recorded` |
| Hamshira | - | [PractitionerRole](#supporting-resources) ga havola | `performer.actor` |
| Yuborish yo'li | [RouteCodeVS](https://dhp.uz/fhir/core/ValueSet-route-code-vs.html) | `SNOMED CT#26643006` (Yutish, og'iz orqali) | `dosage.route` |
| Usul | [DMEDAdministrationMethodVS](ValueSet-dmed-administration-method-vs.html) | - | `dosage.method` |
| Doza | [MedicationTotalVolumeUnitsVS](https://dhp.uz/fhir/core/ValueSet-medication-total-volume-units-vs.html) | `1` `piece` | `dosage.dose` |

`basedOn` va `encounter` DHP da kursning CarePlan i va qabul Encounter i bo'lganda to'ldiriladi, bu ambulator qabulda boshlangan kurslar uchun to'g'ri; kurs identifikatorlari doim yuboriladi. `dosage.method` DMED yuborish usuli kodini, `dosage.route` esa [DMED yuborish usuli](ConceptMap-dmed-administration-method-to-fhir-route.html) ConceptMap i u uchun beradigan yuborish yo'lini o'z ichiga oladi; yo'li yo'q ikki usul uchun faqat `dosage.method` yuboriladi. `occurenceDateTime` - elementning R5 dagi yozilishi.

### Ma'lumotlarni yuborish (Bundle) {#sending-the-data}

Retsept Medication va Provenance bilan, dori berish esa partiya Medication i va ChargeItem bilan tranzaksiya Bundle ida yuboriladi, shunda har biri atomar saqlanadi. Har bir yozuv identifikator bo'yicha shartli yaratishdan foydalanadi, shuning uchun qayta yetkazish dublikat yaratmaydi; yangilanishlar versiyani hisobga oladi.

Misol: [example-prescription-transaction](Bundle-example-prescription-transaction.html), [example-prescription-dispense-transaction](Bundle-example-prescription-dispense-transaction.html)

Muvaffaqiyatli tranzaksiya [example-prescription-transaction-response](Bundle-example-prescription-transaction-response.html) dagi kabi transaction-response Bundle ini qaytaradi. Muvaffaqiyatsizi [example-prescription-operation-outcome](OperationOutcome-example-prescription-operation-outcome.html) dagi kabi OperationOutcome qaytaradi, unda `issue.details` [PrescriptionErrorVS](ValueSet-prescription-error-vs.html) dan kodni, `issue.code` FHIR muammo turini, `issue.expression` esa xatoli maydonning FHIRPath ini o'z ichiga oladi. Hali mosligi yo'q DMED kodi `terminology-crosswalk-not-found` bilan rad etiladi; uning ko'rsatiladigan matni hech qachon kod o'rniga ishlatilmaydi.

### Terminologiya {#terminology}

Ushbu ConceptMap lar DMED kodlarini o'tkazadi. Faqat shubhasiz mosliklar e'lon qilinadi; mosligi yo'q kod tekshirilib qo'shilguncha rad etiladi.

| DMED kodi | ConceptMap | Maqsad | Moslangan |
| :--- | :--- | :--- | :--- |
| Retsept turi | [DMED retsept turi](ConceptMap-dmed-prescription-type-to-medication-request-category.html) | `outpatient` va UZ Core remburslanadigan buyurtma | 2 dan 2 |
| Retsept holati | [DMED retsept holati](ConceptMap-dmed-prescription-status-to-medication-request-status.html) | MedicationRequest holati | 9 dan 8; imzolanmagani hech qachon yuborilmaydi |
| XPN | [DMED XPN](ConceptMap-dmed-prescription-inn-to-medication-classification-cm.html) | UZ Core XPN, aks holda WHO ATC | 1 171 XPN va 2 616 ATC: amaldagi savdo nomlari bor barcha XPN, hech bir ATC kodi mos kelmaydigan 8 tasidan tashqari |
| Dori shakli | [DMED dori shakli](ConceptMap-dmed-prescription-dose-form-to-medication-doseform-cm.html) | UZ Core dori shakli | 372 dan 369 |
| Yuborish yo'li | [DMED yuborish yo'li](ConceptMap-dmed-prescription-route-to-fhir-route.html) | SNOMED CT yoki UZ Core yo'li, aks holda `dosageInstruction.method` | 56 dan 51; qolgan 5 tasi usulni nomlaydi va `method` ga yoziladi |
| Qabul qilish vaqti | [DMED qabul qilish vaqti](ConceptMap-dmed-prescription-receive-mode-to-event-timing.html) | `timing.repeat.when` | 7 dan 6; "istalgan vaqtda" `when` yubormaydi |
| Chastota davri | [DMED chastota davri](ConceptMap-dmed-prescription-frequency-period-to-units-of-time.html) | `timing.repeat.periodUnit` | 4 dan 4 |
| Bekor qilish sababi | [DMED bekor qilish sababi](ConceptMap-dmed-prescription-cancellation-reason-to-status-reason.html) | SNOMED CT, aks holda `statusReason.text` | 2 dan 1; "boshqa" faqat matn bilan yuboriladi |
| Yuborish usuli | [DMED yuborish usuli](ConceptMap-dmed-administration-method-to-fhir-route.html) | SNOMED CT yoki UZ Core yo'li, `dosage.route` da yuboriladi | 21 dan 19 |

XPN mosligi UZ Core da xuddi shu nomli XPN bo'lsa yoki Farmatsevtika qo'mitasi reyestri uni shubhasiz ko'rsatsa UZ Core XPN kodini, aks holda XPN savdo nomlari orasidagi eng ko'p uchraydigan WHO ATC kodini oladi. Farmatsevtika qo'mitasi reyestrining [ATC](ConceptMap-pharmcom-registry-atc-to-who-atc-cm.html), [dori shakli](ConceptMap-pharmcom-registry-dose-form-to-medication-doseform-cm.html) va [faol modda](ConceptMap-pharmcom-registry-substance-to-inn-cm.html) mosliklari reyestr kodlarini xuddi shunday o'tkazadi. UZ Core dagi eskiroq DMED yuborish yo'li kod tizimi matnli kodlardan foydalanadi va bu kodlarning manbai emas.

### Yordamchi resurslar {#supporting-resources}

Yuqoridagi yozuvlar ushbu resurslarga havola qiladi.

| Resurs | Qanday havola qilinadi | Misol | Rol |
| :--- | :--- | :--- | :--- |
| Patient | [UZCorePatient](https://dhp.uz/fhir/core/StructureDefinition-uz-core-patient.html) | [example-prescription-patient](Patient-example-prescription-patient.html) | Dori mo'ljallangan bemor (`subject`, `patient`, `receiver`) |
| Condition | [UZCoreCondition](https://dhp.uz/fhir/core/StructureDefinition-uz-core-condition.html) | [example-prescription-condition](Condition-example-prescription-condition.html) | Oddiy retseptning ko'rsatmasi (`reason`) |
| Condition | [UZCoreCondition](https://dhp.uz/fhir/core/StructureDefinition-uz-core-condition.html) | [example-reimbursement-condition](Condition-example-reimbursement-condition.html) | Remburslash dasturi qoplaydigan tashxis (`reason`) |
| Encounter | [UZCoreEncounter](https://dhp.uz/fhir/core/StructureDefinition-uz-core-encounter.html) | [example-prescription-appointment](Encounter-example-prescription-appointment.html) | Retsept yoki davolash kursi yaratilgan qabul (`encounter`) |
| CarePlan | [UZCoreCarePlan](https://dhp.uz/fhir/core/StructureDefinition-uz-core-careplan.html) | [example-prescription-treatment-course](CarePlan-example-prescription-treatment-course.html) | Dori yuborish tegishli bo'lgan davolash kursi (`basedOn`) |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/StructureDefinition-uz-core-organization.html) | [example-prescription-organization](Organization-example-prescription-organization.html) | Retsept yozgan shifokor, tekshiruvchi va hamshiraning poliklinikasi (ularning rollaridagi `organization`) |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/StructureDefinition-uz-core-organization.html) | [example-prescription-pharmacy](Organization-example-prescription-pharmacy.html) | Dorixona (farmatsevt rolidagi `organization`) |
| PractitionerRole | [UZCorePractitionerRole](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner-role.html) | [example-prescriber-role](PractitionerRole-example-prescriber-role.html) | Retsept yozgan oilaviy shifokor (`requester`, `agent.who`, `signature.who`) |
| PractitionerRole | [UZCorePractitionerRole](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner-role.html) | [example-prescription-reviewer-role](PractitionerRole-example-prescription-reviewer-role.html) | Remburslanadigan retseptlarni tasdiqlaydigan bosh vrach o'rinbosari |
| PractitionerRole | [UZCorePractitionerRole](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner-role.html) | [example-pharmacist-role](PractitionerRole-example-pharmacist-role.html) | Farmatsevt (dori berishdagi `performer.actor`) |
| PractitionerRole | [UZCorePractitionerRole](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner-role.html) | [example-nurse-role](PractitionerRole-example-nurse-role.html) | Hamshira (dori yuborishdagi `performer.actor`) |
| Practitioner | [UZCorePractitioner](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner.html) | [example-prescriber](Practitioner-example-prescriber.html) | Oilaviy shifokor (retsept yozuvchi rolidagi `practitioner`) |
| Practitioner | [UZCorePractitioner](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner.html) | [example-prescription-reviewer](Practitioner-example-prescription-reviewer.html) | Tekshiruvchi (tekshiruvchi rolidagi `practitioner`) |
| Practitioner | [UZCorePractitioner](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner.html) | [example-prescription-pharmacist](Practitioner-example-prescription-pharmacist.html) | Farmatsevt (farmatsevt rolidagi `practitioner`) |
| Practitioner | [UZCorePractitioner](https://dhp.uz/fhir/core/StructureDefinition-uz-core-practitioner.html) | [example-prescription-nurse](Practitioner-example-prescription-nurse.html) | Hamshira (hamshira rolidagi `practitioner`) |
