### Ishlab chiqilmoqda

#### Qo'shildi

[Sanitary Laboratory Compliance Status to Observation Interpretation](ConceptMap-sanitary-lab-compliance-status-to-interpretation.html) SEX LIS dagi ko'rsatkich natijasining me'yorga mosligi holatini, yangi [Sanitary laboratory compliance status](CodeSystem-sanitary-lab-compliance-status-cs.html) kod tizimida kodlangan, `Observation.component.interpretation` bilan moslashtiradi: N, L, H, A va IND; noma'lum va qo'llanilmaydigan holat uchun interpretatsiya yuborilmaydi.

[Sanitary Laboratory DiagnosticReport](StructureDefinition-sanitary-lab-diagnosticreport.html), [ServiceRequest](StructureDefinition-sanitary-lab-servicerequest.html), [Specimen](StructureDefinition-sanitary-lab-specimen.html) va [Result Observation](StructureDefinition-sanitary-lab-result-observation.html) SEX LIS ning obyektda (Location) olingan suv, havo, tuproq va oziq-ovqat namunalarini sanitariya-laboratoriya tekshiruvini uzatadi: yo'llanma, namunalar, har bir ko'rsatkichi component bo'lgan namuna natijasi va tasdiqlangan bayonnoma. SEX LIS obyekt manzilini `subject.display` da yuboradi; Location havolasini PHR menejeri qo'shadi. Terminologiya: tadqiqot turi kategoriyasi uchun oziq-ovqat, havo, tuproq va suvning SNOMED CT kodlaridan iborat, o'zbek va rus tillariga [tarjimalari](CodeSystem-sanitary-research-type-cs.html) bilan [Sanitary research types](ValueSet-sanitary-research-type-vs.html) qiymatlar to'plami va `Observation.component.code` uchun SEX LIS ning o'zbek, rus va ingliz tillaridagi 3 027 ko'rsatkichini o'z ichiga olgan [Sanitary laboratory indicator](CodeSystem-sanitary-lab-indicator-cs.html) kod tizimi ([ValueSet](ValueSet-sanitary-lab-indicator-vs.html)). `ServiceRequest.performerType` dagi laboratoriya bo'limi [Sanitary laboratory departments](ValueSet-sanitary-lab-department-vs.html) qiymatlar to'plamidan olinadi: UZ Core laboratoriya kategoriyalari va sanitariya-gigiyena, radiologiya hamda o‘ta xavfli infeksiyalar laboratoriyalari uchun yangi [Sanitary laboratory department](CodeSystem-sanitary-lab-department-cs.html) kod tizimi. `DiagnosticReport.code` dagi bayonnoma turi [Sanitary laboratory report types](ValueSet-sanitary-lab-report-type-vs.html) qiymatlar to'plamidan olinadi: suv, tuproq va oziq-ovqat uchun UZ Core bayonnoma turlari hamda havo bayonnomasi uchun yangi [Sanitary laboratory report type](CodeSystem-sanitary-lab-report-type-cs.html) kod tizimi. `ServiceRequest.category` dagi tekshiruv turi va `ServiceRequest.code` dagi dalolatnoma shabloni yangi [Sanitary inspection type](CodeSystem-sanitary-inspection-type-cs.html) ([ValueSet](ValueSet-sanitary-inspection-type-vs.html)) va [Sanitary sampling act template](CodeSystem-sanitary-sampling-act-template-cs.html) ([ValueSet](ValueSet-sanitary-sampling-act-template-vs.html)) kod tizimlaridan olinadi. Har bir natija `Observation.focus` da tekshirilayotgan moddaga (UZ Core Substance) ishora qiladi. Misollar: qoldiq xlor me'yordan past va nitratlar me'yor doirasida bo'lgan [ichimlik suvi bayonnomasi](DiagnosticReport-example-sanitary-lab-diagnosticreport.html) hamda laboratoriya rad etgan [namuna olish dalolatnomasi](ServiceRequest-example-sanitary-lab-servicerequest-revoked.html). Dalolatnoma, namuna, laboratoriyada ro'yxatga olish, natija va bayonnoma raqamlari beshta yangi identifikator tizimida uzatiladi, masalan [namuna olish dalolatnomasi raqami](NamingSystem-sanitary-sampling-act-number-system.html). [Sanitary Laboratory](sanitary-laboratory.html) sahifasi namuna olish dalolatnomasidan tasdiqlangan bayonnomagacha bo'lgan jarayonni tasvirlaydi.

[Substance names](ValueSet-substance-names-vs.html) `Specimen.type` dagi namuna turini belgilaydi. U o'zbek va rus tillariga [tarjimalari](CodeSystem-substance-names-snomed-cs.html) bilan SNOMED CT moddalarini va milliy [Substance name](CodeSystem-substance-names-cs.html) kodlarini birlashtiradi.

### Versiya 0.15.0

#### Qo'shildi

[066-shakl](form-066-mapping.html) uchun DMED manba kod tizimlari va ConceptMap'lar qo'shildi, ular tibbiy yordam shakli, yetkazish muddati, o'rin turi, chiqarishdagi holat, to'lov turi, ijtimoiy holat, imtiyoz toifasi va silga qarshi dorilarga chidamlilikni shakl yuboradigan kodlarga moslaydi.

[Ambulance Encounter](StructureDefinition-ambulance-encounter.html) [UZ Core Encounter](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-encounter.html) asosida tez tibbiy yordam chaqiruvini qayd etadi: chaqiruv kartasi raqami, bemor, mas'ul TTY tashkiloti, ishtirokchilar, chaqiruv sababi, haqiqiy davr, tashxislar, natija va bemor yo'naltirilgan joy, shuningdek chaqiruv joyi, [misol](Encounter-example-ambulance-call-encounter.html) bilan. [Ambulance](ambulance.html) sahifasi chaqiruv kartasi maydonlarini unga moslashtiradi. Chaqiruv kartasi raqami yangi [TTY chaqiruv kartasi raqamlari](NamingSystem-ambulance-call-card-number-system.html) identifikator tizimidan foydalanadi: `https://dhp.uz/fhir/core/sid/doc/uz/ambulance-call-card`.

[DMED davolash asoslari kodlari](CodeSystem-dmed-orders-service-request-basis-cs.html), ularning [qiymatlar to'plami](ValueSet-dmed-orders-service-request-basis-vs.html) va [ConceptMap](ConceptMap-dmed-orders-service-request-basis-to-dhp.html) qo'shildi, ular barcha 3411 ta DMED davolash asosini ekvivalent DHP kodlariga moslashtiradi.

[Farmatsevtika qo'mitasi reyestri ATX kodlari xaritasi](ConceptMap-pharmcom-registry-atc-to-who-atc-cm.html) WHO ATC 2026 da yo'q 76 ta [eskirgan reyestr ATX kodini](CodeSystem-pharmcom-registry-atc-cs.html) joriy WHO ATC kodlari bilan bog'laydi.

[Farmatsevtika qo'mitasi reyestri dori shakllari xaritasi](ConceptMap-pharmcom-registry-dose-form-to-medication-doseform-cm.html) reyestrning 650 ta dori shaklini UZ Core dori shakllari bilan bog'laydi.

[Farmatsevtika qo'mitasi reyestri faol moddalar xaritasi](ConceptMap-pharmcom-registry-substance-to-inn-cm.html) INN kodlari bor preparatlardagi 1 802 ta [reyestr faol moddasidan](CodeSystem-pharmcom-registry-substance-cs.html) 1 426 tasini, tuzlar va gidratlar bilan birga, `Medication.ingredient` uchun UZ Core INN kodlari bilan bog'laydi.

[Procedure priority](ValueSet-procedure-priority-vs.html) - yangi qiymatlar to'plami, u asosiy operatsiyani HL7 v2 0418 jadvalining `1` (asosiy aralashuv) kodi, yondosh operatsiyalarni esa `2` (yondosh aralashuv) kodi bilan belgilaydi, ularning rus va o'zbek tillaridagi nomlari [qo'shimchada](CodeSystem-procedure-priority-cs.html) berilgan. [Surgical procedure](StructureDefinition-form-066-surgical-procedure.html) ga u uchun ixtiyoriy `category[priority]` kesimi qo'shildi, uni [066-shakl](form-066-mapping.html) moslashtirishi to'ldiradi.

[Retseptlar integratsiyasi](prescription.html) DMED elektron retseptlar, tasdiqlash, dori berish va dori yuborish ma'lumotlarini DHP ga qanday yuborishini beshta Prescription profili bilan tavsiflaydi. ConceptMap lar DMED retsept turi va holati, INN, dori shakli, yuborish yo'li, qabul qilish vaqti, chastota davri va bekor qilish sababini UZ Core va xalqaro kodlarga o'tkazadi. Faqat shubhasiz moslik e'lon qilinadi, shuning uchun mosligi yo'q DMED qiymati tekshirilguncha rad etiladi. Dori yuborish DMED post omboridagi dori yuborilgan pozitsiyaga havola qiladi: bu seriya raqami va yaroqlilik muddati bo'lgan bitta partiya, uning identifikatori yangi [DMED davolash kursi ombor pozitsiyasi](NamingSystem-dmed-treatment-item-identifier-system.html) identifikator tizimida. Dori yuborish, agar DHP da mavjud bo'lsa, kurs yaratilgan qabul Encounter iga va kursning CarePlan iga havola qiladi va kurs hamda kurs tayinlovi id larini doim yangi [DMED davolash kursi](NamingSystem-dmed-treatment-course-identifier-system.html) va [DMED davolash kursi tayinlovi](NamingSystem-dmed-treatment-course-order-identifier-system.html) identifikator tizimlarida yuboradi. Retsept ham u yozilgan qabul Encounter iga havola qilishi mumkin. Dori berish GTIN va Asl Belgisi kodlarini alohida identifikatorlarda uzatadi, berish hodisasining kaliti faqat DMED identifikatoridir, berishdan bosh tortish esa `declined` holati va sabab bilan uzatiladi. Imzo Provenance i UZ Core DeviceRequest ga ham havola qila oladi - bachadon ichi tizimiga retsept uchun.

#### O'zgartirildi

[003-shakl](form-003-mapping.html), [011-shakl](form-011-mapping.html) va [096-shakl](form-096-mapping.html) misollari dori vositalarini SNOMED CT modda kodlari o'rniga INN kodlari bilan kodlaydi, UZ Core MedicationRequest endi shuni tavsiya qiladi.

[096-shakl](form-096-mapping.html) va [097-shakl](form-097-mapping.html) endi statsionarda bo'lish davomida `preliminary` holatida emas, balki yozuv yopilgach `final` holatida, keyingi tahrirlarda esa `amended` holatida yuboriladi. 097-shakl tirik tug'ilgan bolaga JShShIR berilgach yoki u vafot etganda, o'lik tug'ilgan bola uchun esa tug'ruqdan so'ng darhol yuboriladi. JShShIRsiz bola `MRT` (Temporary Medical Record Number) identifikatori bilan identifikatsiya qilinadi. Ikkala shakl DMED integratsiyasi uchun yangi kodlarni ham oldi: homila oldinda keluvchi qismining qo'shimcha turlari, qabul paytidagi o'nta LOINC tahlili, ilgari kodsiz yuborilgan maydonlar uchun kodlar va `discharge` (Chiqarishdagi tashxis) tashxis roli.

[Blood Service Operations](CodeSystem-blood-component-processing-cs.html) plazma uchun `bcproc-0001-00005` (Fraksiyalashga yo'naltirish) kodi bilan to'ldirildi.

[Blood ServiceRequest](StructureDefinition-blood-servicerequest.html) uchun yangi muzlatilgan plazma birligi va ijrochi sifatida fraksiyalash korxonasi ko'rsatilgan [fraksiyalashga yo'naltirish misoli](ServiceRequest-example-blood-plasma-fractionation-order.html) qo'shildi.

Dispanser hisobi EpisodeOfCare misollari hamda [027-shakl](form-027-mapping.html), [Narkologiya](narcology.html), [Psixiatriya](psychiatry.html) va [Gepatit](hepatitis.html) sahifalari `mserv-0001-00004` (Davolash xizmatlari) yoki `mserv-0001-00001` (Profilaktik xizmatlar) o'rniga Core `chr-0130-0001` (Dispanser kuzatuvi) turidan foydalanadi.

[Donorni chetlatish sabablari](CodeSystem-donor-deferral-reason-cs.html) `donrsn-0001-00042` (Probirkani qabul qilishdan rad etish) kodi bilan to'ldirildi.

[ServiceRequest treatment bases](CodeSystem-orders-service-request-basis-cs.html) DHP ro'yxatiga moslashtirildi: 188 ta kod qayta nomlandi.

#### Buzuvchi o'zgarishlar

[003-shakl](form-003-mapping.html) va [027-shakl](form-027-mapping.html) endi `https://dhp.uz/fhir/core/sid/doc/uz/medical-record-number` tizimida statsionar karta raqami o'rniga axborot tizimi bergan gospitalizatsiya identifikatorini uzatadi, karta raqami esa 003-shakl bo'limi matnida qoladi. 066, 066-1, 096 va 097-shakllar uni allaqachon uzatadi.

[096-shakl](form-096-mapping.html) har bir chaqaloq Patient'ini 097-shakldagi kabi DMED tibbiy karta raqami o'rniga JShShIR bo'yicha, o'lik tug'ilgan yoki JShShIR olgunga qadar vafot etgan bolani esa `MRT` (Temporary Medical Record Number) identifikatori bo'yicha identifikatsiya qiladi. Shakl har bir tirik tug'ilgan bolaga JShShIR berilgach yuboriladi. Har bir chaqaloqning bolaning Patient'iga tegishli `chr-0035-00013` (Bola tirik / o'lik tug'ilgani) panel Observation'i bor, uning `hasMember`i bolaning kuzatuvlarini sanaydi, masalan tug'ilish tartibi, jinsi va tug'ruq turi. Gonoblenoreya profilaktikasi endi Procedure o'rniga shu kuzatuvlardan biri. `form-096-history` va `form-096-current-pregnancy` so'rovnomalari olib tashlandi, anamnez va joriy homiladorlik bo'limlari QuestionnaireResponse o'rniga Observation qabul qiladi. Tug'ruq faoliyatining boshlanishi (LOINC `56866-7` Onset of painful contractions) matn emas, sana sifatida, onaning o'limi esa `Patient.deceased[x]` o'rniga `exp` (Expired) chiqarish natijasi bilan yuboriladi.

[ServiceRequest treatment bases](CodeSystem-orders-service-request-basis-cs.html) DHP ro'yxatida yo'q 48 ta kodni foydalanishdan chiqardi, shuning uchun ularni yangi ma'lumotlarda ishlatib bo'lmaydi.

#### Hujjatlashtirish

[Blood Donor Eligibility Flag](StructureDefinition-blood-donor-eligibility-flag.html): chetlatishni muddatidan oldin olib tashlash asosi flagning [workflow-statusReason](https://hl7.org/fhir/extensions/StructureDefinition-workflow-statusReason.html) kengaytmasiga yoziladi, [Provenance misoli](Provenance-example-blood-donor-deferral-lifted-provenance.html) esa endi `activity` `amend` bilan UZ Core Provenance, chunki UZ Core 0.15.0 Provenance `target` ida Flag ga ruxsat beradi.

Documents menyusida shakllar sarlavhasi bilan nomlanadi, masalan Form 096 Mapping o'rniga Form 096 Maternity Medical Record.

Integrations menyusidagi integratsiyalar alifbo tartibida joylashtirildi.

[Orders](orders.html) sahifasi boshqa integratsiya sahifalari shaklida qayta yozildi: resurslar diagrammasi va har bir resurs uchun bitta moslik jadvali - yo'llanma, har bir tasdiqlash bosqichi, imtiyoz va chiqish epikrizi. Imtiyoz misoli endi sahifada tavsiflanganidek UZ Core ijtimoiy-iqtisodiy kuzatuvi.

### Versiya 0.14.0

#### Qo'shildi

003-shakl uchun DMED tokenlari kod tizimlari va [ConceptMap'lar](form-003-mapping.html) titul varag'i qiymatlarini (bemorni tashish usuli, davolash natijasi, mehnat qobiliyati, yotqizish sababi va qabulda tekshiruv) hujjat yuboradigan kodlarga moslashtiradi, qon guruhi, Rezus mansubligi va tashxis turi esa 111 va 027-shakl xaritalarini qayta ishlatadi.

027-shakl uchun DMED tokenlari kod tizimlari va [ConceptMap'lar](form-027-mapping.html) tashxis turini hamda yotqizish turi, maqsadi va holatini moslashtiradi. [Hospitalization purpose](CodeSystem-hospitalization-purpose-cs.html) va [Hospitalization referral order parameter](CodeSystem-hospitalization-referral-order-parameter-cs.html) kod tizimlari core `encounter-type-cs`da yo'q yo'llanma maqsadlarini va davolash sharoitini kodlaydi, ikkinchi [misol](Bundle-example-form-027-emergency-admission.html) esa yo'llanmasiz shoshilinch yotqizishni ko'rsatadi.

[Blood InventoryReport](StructureDefinition-blood-inventoryreport.html) qon zaxiralarini saqlash joyi, qon guruhi va mahsulot turi bo'yicha [zaxira holati](InventoryReport-example-blood-inventory-snapshot.html) yoki [utilizatsiya](InventoryReport-example-blood-inventory-disposal.html) sifatida uzatadi, [Blood Service](blood-service.html#stock) sahifasi esa zaxiralarni hisobga olishda undan foydalanadi. Har bir pozitsiya toifasi o'zbek va rus tillaridagi [tarjimalari](CodeSystem-blood-group-rh-snomed-cs.html) bilan SNOMED CT [qon guruhi va Rezus mansubligi](ValueSet-blood-group-rh-vs.html) qiymatlar to'plamidan, mahsulot esa UZ Core qon mahsuloti turlari to'plamidan olinadi.

[Dispensary Condition](StructureDefinition-dispensary-condition.html) bemor dispanser hisobiga olingan tashxisni qayd etadi. DMED `disease_nature` qiymati o'tkir va yarim o'tkir kasallik uchun HL7 `condition-diseaseCourse` kengaytmasida yoki hayotda yoki joriy yilda birinchi marta aniqlangan kasallik uchun yangi [Dispensary Disease Episodicity](StructureDefinition-dispensary-disease-episodicity.html) kengaytmasida, joriy yil uchun mahalliy `chr-0128-0005` dan tashqari SNOMED CT kodlari bilan yuboriladi. [DMED ConceptMap](ConceptMap-dmed-dispensary-disease-nature-to-dhp.html) har bir DMED qiymati uchun kodni beradi. Misollar [o'tkir miokard infarkti](Condition-example-dispensary-condition.html)ni uning [dispanser EpisodeOfCare](EpisodeOfCare-example-dispensary-episode-of-care.html)i bilan va [joriy yilda birinchi marta aniqlangan gipertenziya](Condition-example-dispensary-condition-first-this-year.html)ni ko'rsatadi.

#### O'zgartirildi

[003-shakl](StructureDefinition-form-003-inpatient-medical-record-composition.html) bo'limlari va yakuniy tashxis rollari ixtiyoriy, shuning uchun hujjat faqat mavjud ma'lumotlarni yuboradi, yangi [qisman misol](Bundle-example-form-003-partial-inpatient-medical-record.html)dagi kabi. Vafotdan keyingi xulosa autopsiya hisoboti kodi o'rniga LOINC `47046-8` "Summary of death note" bilan kodlanadi, kasallik boshlanishidan yotqizishgacha o'tgan vaqt joriy DMED integratsiyasidan chiqarilgan, yillik yotqizishlar soni esa joriy yotqizishni ham o'z ichiga oladi. Encounter.identifier medical-record-number tizimida statsionar tibbiy karta raqamini saqlaydi; raqam bo'lim matnida ham qoladi. Encounter.length yuqoriga yaxlitlangan o'rin-kunlar sonini uzatadi. O'lchov sanasi bo'lmagan bo'y, vazn va harorat bo'lim matnida, og'riqsizlantirish usuli esa operatsiyaga izoh sifatida yuboriladi, shuning uchun og'riqsizlantirish usuli kod tizimi va qiymatlar to'plami olib tashlandi. Ma'muriy ma'lumotlar bo'limi to'lov turi uchun Coverage'ga ham havola qilishi mumkin, qabulda tekshiruv natijalari esa [Positive / Negative Result](ValueSet-positive-negative-result-vs.html) qiymatlar to'plamidan olinadi.

[027-shakl](StructureDefinition-form-027-medical-record-extract-composition.html) ambulator va statsionar kartadan ko'chirmalar uchun `emdoc-0010-0106` kodini ishlatadi, ularni `Encounter.class` (`AMB` yoki `IMP`) farqlaydi. Belgilangan `type` endi eski "Extract from inpatient medical record" nomini o'z ichiga olmaydi. 1-band - bemorning Med ID raqami, ambulator qabul tibbiy karta raqami tizimi o'rniga yangi [tibbiy holat raqami](NamingSystem-medical-case-number-system.html) tizimida aniqlanadi, fon va raqobat kasalliklari esa bosiladigan uchta rol bilan birga yuboriladi. Gospitalizatsiyaga yo'llanma statsionar tibbiy kartaning berilgan raqamini mavjud bo'lsa, qabul qiluvchi shifoxona va bo'limni `performer`da hamda davolash sharoitini buyurtma parametri sifatida uzatadi.

[Bachadon bo'yni va ko'krak bezi saratoni skriningi](cervical-breast-cancer-screening.html) resurslari dasturni UZ Core ning [sog'liqni saqlash dasturi](https://dhp.uz/fhir/core/uz/NamingSystem-uzb-health-program.html) tizimida ko'rsatadi, shuning uchun ushbu qo'llanmaning skrining dasturi turi nom tizimi olib tashlandi. Tizim URI si `https://dhp.uz/fhir/core/sid/prg/uz/program` va qiymatlar o'zgarmagan.

[Blood Service Operations](CodeSystem-blood-component-processing-cs.html) (avvalgi nomi Blood component processing operations): qon mahsulotining sifat nazorati kodi qo'shildi.

[Blood ServiceRequest](StructureDefinition-blood-servicerequest.html): active, completed va revoked holatlaridagi qon mahsuloti sifat nazorati misollari va ekspeditor PractitionerRole misoli qo'shildi.

Qo'llanma sahifalari [DHP dasturchilar hujjatlari](https://docs.dhp.uz/uz/) uslubida bezatilgan: Onest va JetBrains Mono shriftlari, DHP yashil ranglari va logotipi, yangilangan sarlavha, menyu, jadvallar, eslatmalar va nusxa olish tugmasi bilan kod bloklari. Sarlavhadagi mavzu menyusi yorug', qorong'i yoki tizimdagidek mavzuni tanlaydi.

Qo'llanma [UZ Core 0.14.0](https://dhp.uz/fhir/core/changelog.html) ga bog'liq.

[Surgical procedure](StructureDefinition-form-066-surgical-procedure.html) (avvalgi nomi Form 066 Surgical Procedure) endi faqat 066-shaklga tegishli emas va [003-shakl](form-003-mapping.html)dagi operatsiyalarni ham profillaydi. Profilning id va kanonik URL manzili o'zgarmagan.

#### Hujjatlashtirish

[Blood Donor Eligibility Flag](StructureDefinition-blood-donor-eligibility-flag.html): chetlatishni muddatidan oldin olib tashlash tavsiflandi - flag `inactive` ga o'tkaziladi, Provenance esa kim va nima sababdan olib tashlaganini qayd etadi ([misol](Provenance-example-blood-donor-deferral-lifted-provenance.html)).

### Versiya 0.13.1

#### Qo'shildi

[Orders](orders.html): yo'llanma va kelishuv vazifalari profillari, terminologiya, davlat hisobidan davolash asoslari va SBDL mezonlari, huquqiy moliyalashtirish asoslari, gospitalizatsiya hamda chiqarish hujjati bo'limlari misollari qo'shildi. UZ Core #402 funksiyalari Integrations ga ko'chirildi; hujjatlar ingliz, rus va o'zbek tillarida mavjud.

### Versiya 0.13.0

#### Qo'shildi

[003-shakl - statsionar bemorning tibbiy kartasi](StructureDefinition-form-003-inpatient-medical-record-composition.html) FHIR hujjati sifatida profillangan bo'lib, Composition ning 20 ta bo'limi orqali ma'muriy va shaxsiy ma'lumotlar, qabul qilish, qabulda tekshiruv, birlamchi ko'rik, tekshiruv rejasi va natijalari, tashxislar, operatsiyalar, dori va muolaja varaqalari, harorat varaqasi, kasallik kechishi, davolash natijasi, vaqtincha mehnatga layoqatsizlik, patologoanatomik xulosa va mas'ul shaxslarni qamrab oladi. Uning namunaviy hujjat-Bundle'i va [maydonma-maydon moslashtirish sahifasi](form-003-mapping.html) mavjud. Yordamchi terminologiya: anesteziya usuli, [o'lim holatlari](CodeSystem-death-context-cs.html), [shifoxona parhezi](CodeSystem-hospital-diet-type-cs.html), [bemorni tashish usuli](CodeSystem-patient-transport-mobility-cs.html) va [mehnat qobiliyati](CodeSystem-work-capacity-status-cs.html) uchun mahalliy kod tizimlari, har biri o'z qiymatlar to'plami bilan, hamda 003-shakl [kuzatuv](CodeSystem-form-003-observation-code-cs.html) va [bo'lim](CodeSystem-form-003-section-cs.html) kodlari.

[027-shakl, bemorning tibbiy kartasidan ko'chirma](StructureDefinition-form-027-medical-record-extract-composition.html) FHIR hujjati sifatida profillandi: ro'yxatga olish va shaxsiy ma'lumotlar, manzil, yo'llanma va tashxis, klinik ma'lumotlar, davolash va tavsiyalar, keyingi tadbirlar va mas'ul shaxslar Composition'ning 8 ta bo'limida. Unga hujjat namunasi (Bundle) va [maydonlarni moslashtirish sahifasi](form-027-mapping.html) ilova qilingan. [Hujjat toifalari](CodeSystem-document-category-cs.html) kod tizimiga `form-027` kodi qo'shildi.

[044-shakl, xorijga ketayotganlar uchun tibbiy ma'lumotnoma](StructureDefinition-form-044-travel-clearance-composition.html) FHIR hujjati sifatida profillandi: shaxsiy ma'lumotlar, kechirgan yuqumli kasalliklar, komissiyaning borish mamlakati va xizmat safari muddati bilan chet elga chiqishga ruxsati, yashash joyi, komissiya raisi va a'zolari - 5 ta Composition bo'limida. Hujjat namunasi (Bundle) va [maydonma-maydon moslashtirish sahifasi](form-044-mapping.html) bilan birga. Ma'lumotnoma raqami yangi [tibbiy ma'lumotnoma raqami](NamingSystem-medical-certificate-number-system.html) identifikator tizimidan `https://dhp.uz/fhir/core/sid/doc/uz/medical-certificate-number` foydalanadi, [hujjat toifalari](CodeSystem-document-category-cs.html) kod tizimiga `form-044` kodi qo'shildi, mahalliy [044-shakl kuzatuv kodlari](CodeSystem-form-044-observation-code-cs.html) esa chet elga chiqishga ruxsat va xizmat safari muddatini qamrab oladi.

[Blood Donor Eligibility Flag](StructureDefinition-blood-donor-eligibility-flag.html) [UZ Core Flag](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-flag.html) asosida donor qon topshirishi mumkinligini yoki vaqtincha yoki doimiy chetlatilganini qayd etadi; [ruxsat](Flag-example-blood-donor-eligible.html), [vaqtincha](Flag-example-blood-donor-temporary-deferral.html) va [doimiy](Flag-example-blood-donor-permanent-deferral.html) chetlatish misollari bor. Chetlatishda `workflow-reason` kengaytmasi sababni mahalliy [chetlatish sabablari](CodeSystem-donor-deferral-reason-cs.html) kod tizimidan ([ValueSet](ValueSet-donor-deferral-reason-vs.html)) beradi.

[Blood Service](blood-service.html) sahifasi qon xizmatini - donorni ro'yxatga olish va tekshirishdan qon olish, komponentlar, zaxiralar, yetkazib berish va transfuziyagacha - UZ Core profillari va [Blood Service Registration Observation](StructureDefinition-blood-service-registration-observation.html) orqali tavsiflaydi. U komponent hajmi va gematokriti, donatsiya va transfuziya asoratlari, zaxira hisobotlari, guruhlangan yetkazib berish so'rovlari va birliklarni retsipiyentlarga berishni tavsiflaydi.

[Blood ServiceRequest](StructureDefinition-blood-servicerequest.html) alohida tekshiruvlar, panellar va qayta ishlash operatsiyalarini buyuradi; so'rov va donatsiya raqamlari tizimlari, Patient yoki Location subyekti, BloodLabCodesVS va BloodComponentProcessingCS, SNOMED CT operatsiya kodlari va 15 ta misol qo'shildi.

[Blood Transfusion Assessment Observation](StructureDefinition-blood-transfusion-assessment-observation.html) retsipiyent va bitta qon birligi o'rtasidagi ABO, Rh-Hr bo'yicha moslik va biologik sinamani SNOMED CT natijalari bilan qayd etadi, [Blood Recipient History Observation](StructureDefinition-blood-recipient-history-observation.html) esa u tayanadigan retsipiyentning transfuzion va akusherlik anamnezini qayd etadi.

[Donor so‘rovnomasi](forms.html#donor-questionnaire) o‘zbek, rus va ingliz tillarida 35 savol, bemor bilan [to‘ldirilgan javob namunasi](QuestionnaireResponse-example-donor-questionnaire-response.html) va qaysi javoblar chetlatishga olib kelishi mumkinligi haqidagi [Blood Service bosqichini](blood-service.html#interviewing) taqdim etadi. Donorni chetlatish sabablari kod tizimi qayta ishlatiladi. Dastur konteksti so‘rovnomani so'rovnomalar sahifasida guruhlaydi.

[Qidiruv](search.html) sahifa sarlavhasidagi yangi maydondan ochiladi. U resurslarni sarlavhasi, nomi, URL yoki tavsifi bo'yicha, shuningdek kod tizimlari, qiymatlar to'plamlari va ConceptMaplardagi kodlar, atamalar va moslashtirishlarni ingliz, rus va o'zbek tillarida topadi. Natijalarni resurs turi bo'yicha filtrlash mumkin.

UZ Core Observation asosidagi [Blood Service Registration Observation](StructureDefinition-blood-service-registration-observation.html) shaxsning qon xizmatida donor yoki retsipiyent sifatida ro'yxatga olinishini qayd etadi. U ro'yxatga olish raqami, bemor, sana va vaqt, Encounter va ijrochini o'z ichiga oladi. Komponent slayslari donor uchun donor toifasi, donatsiya to'lovi va turini, retsipiyent uchun XKT-10 bo'yicha tashxisni saqlaydi; retsipiyentni ro'yxatga olishda donor komponentlari bo'lmaydi. Misollar kadr donor, zaxira donor va retsipiyentni, retsipiyent uchun ro'yxatga olish Encounter'i va registrator Practitioner'ini qamrab oladi.

Yordamchi terminologiya: ro'yxatga olish turlari ([ValueSet](ValueSet-blood-service-registration-type-vs.html)) va komponent kodlari uchun [qon xizmati kuzatuv turi](CodeSystem-blood-service-observation-type-cs.html) kod tizimi, [donor toifasi](ValueSet-donor-category-vs.html) qiymatlar to'plami (kadr donor uchun SNOMED CT `275561000`, zaxira donor uchun mahalliy [kod](CodeSystem-donor-category-cs.html)), [donatsiya to'lovi](CodeSystem-donation-compensation-cs.html) ([ValueSet](ValueSet-donation-compensation-vs.html)) uchun mahalliy kod tizimi, SNOMED CT [donatsiya turi](ValueSet-donation-type-vs.html) qiymatlar to'plami, hamda SNOMED CT kodlarining o'zbekcha va ruscha [tarjimalari](CodeSystem-blood-service-snomed-translations-cs.html). Ro'yxatga olish raqami yangi [qon xizmatida ro'yxatga olish raqami](NamingSystem-blood-registration-number-system.html) identifikator tizimidan foydalanadi: `https://dhp.uz/fhir/core/sid/doc/uz/blood-registration`.

#### O'zgartirildi

[011-shakl](StructureDefinition-form-011-hemodialysis-composition.html), [066-shakl](StructureDefinition-form-066-hospital-discharge-composition.html), [066-1-shakl](StructureDefinition-form-066-1-psychiatric-discharge-composition.html) va [130-shakl](StructureDefinition-form-130-laboratory-test-results-composition.html) Composition'lari endi `status` ni `final` ga qotirmaydi, shuning uchun hujjat [hayot sikli](document-statuses.html) bo'yicha `preliminary`, `amended` va `entered-in-error` holatlaridan o'ta oladi.

066-shakl misolidagi ICHI kodlashlari ICHI `2026.9.17` versiyasini, [Cancer Condition](StructureDefinition-cancer-condition.html) misolidagi ICCC-3 kodlashi esa `0.13.0` versiyasini ko'rsatadi, UZ Core 0.13.0 talab qilganidek.

[111-shakl](StructureDefinition-form-111-pregnant-woman-individual-card-composition.html) Composition'idagi CarePlan yozuvlari istalgan CarePlan emas, UZ Core CarePlan ga havola qiladi.

[Amniotik suyuqlik xususiyatlari](ValueSet-amniotic-fluid-characteristic-vs.html) qiymatlar to'plami va 096-shakl SNOMED CT qo'shimchasi `168090003` uchun amaldagi `Amniotic fluid clear` ko'rinishidan foydalanadi.

Har bir Questionnaire sahifasida shaklni NLM form viewer da ochgan havola endi uni [so'rovnomalar](forms.html) sahifasida ochadi, gepatit, bachadon bo'yni va sut bezi saratoni skriningi hamda 096-shakl sahifalari ham so'rovnomalarga o'sha yerga havola qiladi. Skrining xavfi so'rovnomalariga javob misollari so'rovnomalarga versiyasiz havola qiladi.

Har bir tildagi resursning JSON nusxasi endi boshqa tillarni paketdagidek `translation` kengaytmalarida saqlaydi; avval ingliz, rus va o'zbek sahifalaridagi JSON'da ular olib tashlangan edi.

Qo'llanma [UZ Core 0.13.0](https://dhp.uz/fhir/core/changelog.html) ga bog'liq. [Narcology and Psychiatry Flag](StructureDefinition-narcology-psychiatry-flag.html) [UZ Core Flag](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-flag.html) asosida, [Sick Leave CarePlan](StructureDefinition-sick-leave-careplan.html) esa [UZ Core CarePlan](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-careplan.html) asosida. Mahalliy `flag-status-cs` va `flag-status-vs` olib tashlandi: flag holati xuddi shu HL7 kodlariga ega UZ Core [Flag status](https://dhp.uz/fhir/core/uz/ValueSet-flag-status-vs.html) qiymatlar to'plamidan foydalanadi.

#### Hujjatlashtirish

[066-shakl](form-066-mapping.html) va [097-shakl](form-097-mapping.html) moslashtirish sahifalari tibbiy karta raqamini misollardagidek Composition.identifier ga emas, `https://dhp.uz/fhir/core/sid/doc/uz/medical-record-number` tizimi bilan Encounter.identifier ga moslashtiradi.

Har bir shakl moslashtirish sahifasi o'zining [shakllar sharhi](forms-overview.html) jildiga havola qiladi va har bir profilga faqat birinchi eslatilganda havola beradi. [Gepatit](hepatitis.html) sahifasidagi jadval sarlavhalari boshqa integratsiya sahifalariga mos keladi.

[Shakllar sharhi](forms-overview.html) va uning 11 ta jild sahifasi diagrammalari bilan birga rus va o'zbek tillarida mavjud.

### Versiya 0.12.1

#### O'zgartirildi

[097-shakl](form-097-mapping.html) va [111-shakl](form-111-mapping.html) qiymatlar to'plamlari o'zlarining SNOMED CT va LOINC qo'shimchalariga havola qiladi, shuning uchun ularning kodlari rus va o'zbek tillarida ko'rsatiladi.

[097-shakl](form-097-mapping.html) namunalaridagi tashkilotlar 0.12.0 versiyasidan beri boshqa shakllar namunalaridagi kabi Soliq STIR bo'yicha identifikatsiya qilinadi. K vitamini Medication resursi XPN kodi bilan UZ Core Medication bo'ladi, hujjat esa chiqarilish sanasi bilan belgilanadi.

[097-shakl](StructureDefinition-form-097-newborn-development-composition.html) profilaktika va emlash bo'limi yozuvlari istalgan Immunization emas, [UZ Core Immunization](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-immunization.html) ga havola qiladi, shuning uchun 097-shaklda yuboriladigan emlashlar UZ Core ga mos keladi.

Apgar komponentlari bahosi, chaqaloq terisining asosiy rangi va chaqaloqni parvarish qilish joyi kodlar tizimlari va qiymatlar to'plamlari (`apgar-component-score-cs`, `newborn-skin-color-basic-cs`, `newborn-care-location-cs` va ularning `-vs` qiymatlar to'plamlari) olib tashlandi. Ularga hech bir profil bog'lanmagan: 097-shakl Apgar bahosini LOINC bilan, teri rangini esa [Newborn Skin Color Detailed](ValueSet-newborn-skin-color-detailed-vs.html) to'plamidan kodlaydi.

[111-shakl](StructureDefinition-form-111-pregnant-woman-individual-card-composition.html) ro'yxatga olish bo'limi yozuvlari [UZ Core Socioeconomic Observation](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-socioeconomic-observation.html) ham bo'lishi mumkin. [Previous Pregnancy Outcome](ValueSet-form111-previous-pregnancy-outcome-vs.html) to'plamiga homila tushishi (SNOMED CT `17369002`) qo'shildi. [111-shakl xaritalashi](form-111-mapping.html) Composition.status hayot siklini tavsiflaydi: karta ochiq bo'lganda `preliminary`, yopilgandan keyin `final`, keyingi tuzatishlar uchun `amended` va karta xato sifatida bekor qilinsa `entered-in-error`. [Homilador ayol individual kartasi raqami](NamingSystem-antenatal-card-number-system.html) Encounter.identifier da emas, EpisodeOfCare.identifier da uzatiladi.

### Versiya 0.12.0

#### Qo'shildi

[111-shakl - homilador va tuqqan ayolning individual kartasi](StructureDefinition-form-111-pregnant-woman-individual-card-composition.html) FHIR hujjati sifatida profillangan bo'lib, Composition ning 16 ta bo'limi orqali ro'yxatga olish, tashxis, homiladorlik yakuni, anamnez, ko'riklar, takroriy tashriflar, tug'ishga tayyorlash, patronaj tashriflari, perinatal xavfni baholash va mutaxassislar xulosalarini qamrab oladi. Uning namunaviy hujjat-Bundle'i va [maydonma-maydon moslashtirish sahifasi](form-111-mapping.html) mavjud.

[Tug'ruq tibbiy kartasi, 096-shakl](StructureDefinition-form-096-maternity-medical-record-composition.html), FHIR hujjati sifatida profillandi: qabul qilish, tibbiy va akusherlik anamnezi, joriy homiladorlik, akusherlik ko'rigi, tug'ruq kechishi, chaqaloq haqidagi yozuv, tug'ruqdan keyingi davr, dori, tekshiruv va muolaja tayinlovlari, ishlatilgan materiallar, mehnatga layoqatsizlik varaqalari va mas'ul shaxslar - Composition'ning 13 bo'limida. Hujjat namunalari, jumladan antenatal va intranatal o'lik tug'ilish bilan, va [maydonlar moslashtirish sahifasi](form-096-mapping.html) qo'shildi. 111-shakl bilan umumiy maydonlar 111-shakldagi kodlardan foydalanadi. Har bir chaqaloq alohida Patient bo'ladi va JShShIRi bo'lmaguncha DMED tibbiy karta raqami bilan aniqlanadi; 097-shakl xuddi shu Patient'dan foydalanadi va JShShIR berilganda uni qo'shadi.

[Yangi tug'ilgan chaqaloq rivojlanishining tibbiy kartasi, 097-shakl](StructureDefinition-form-097-newborn-development-composition.html), FHIR hujjati sifatida profillandi: ona haqida ma'lumot va antenatal anamnez, tug'ruq, chaqaloqning birlamchi ko'rigi, oziqlantirish, kundalik kuzatuv va shifokor ko'rigi, tana vazni, profilaktika va immunizatsiya, skrining, chiqarish, o'tkazish yoki o'lim - Composition'ning 11 bo'limida. Hujjat namunalari, jumladan tirik va o'lik tug'ilish natijalari bilan, va [maydonlar moslashtirish sahifasi](form-097-mapping.html) qo'shildi.

[Saraton registri](cancer.html) foydalanuvchi rollari uchun [kodlar tizimi](CodeSystem-cancer-registry-roles-cs.html) va UZ Core lavozim va kasb kodlariga [ConceptMap](ConceptMap-cancer-registry-role-to-dhp-position-cm.html) qo'shildi: tizim administratori, registrator, muassasa administratori va tadqiqotchi.

Skrining terminologiyasi o'zbek va rus tillariga tarjima qilindi. Skrining qiymatlar to'plamlari 202 ta konseptni qamrab olgan yangi [SNOMED CT qo'shimchasiga](CodeSystem-screening-snomed-translations-cs.html) havola qiladi, [LOINC qo'shimchasi](CodeSystem-screening-laboratory-cs.html) esa 3 tadan 41 ta kodgacha kengaydi. Undagi suyuqlik sitologiyasi va OPV kodlari endi surtma olishni emas, tekshiruvning o'zini nomlaydi.

#### O'zgartirildi

Qo'llanma [UZ Core 0.12.0](https://dhp.uz/fhir/core/changelog.html) asosida yig'iladi. Undagi yagona buzuvchi o'zgarish, mutaxassis sertifikati identifikatori tizimi, bu qo'llanmaga taalluqli emas. UZ Core endi `order-service` harakat kodini o'zi tarjima qiladi, shuning uchun bu qo'llanmaning harakat kodlari qo'shimchasi olib tashlandi.

[066-shakl](form-066-mapping.html), [066-1-shakl](form-066-1-mapping.html) va [111-shakl](form-111-mapping.html) namunalaridagi tashkilotlar UZ Core Organization profilining `taxId` kesimida Soliq STIR bo'yicha identifikatsiya qilinadi (`https://dhp.uz/fhir/core/sid/org/uz/soliq`). Mahalliy [tashkilot kodi](NamingSystem-organization-code.html) identifikator tizimi `https://dhp.uz/fhir/core/sid/uz/organization-code` iste'moldan chiqarildi: uning kanonik URL manzili saqlanadi, lekin yangi ma'lumotlarda undan foydalanmaslik kerak.

#### Buzuvchi o'zgarishlar

[Bachadon bo'yni skriningidagi](cervical-breast-cancer-screening.html) kolposkopiya xulosalari SNOMED CT da konsepti bo'lsa, SNOMED CT bilan kodlanadi. Lokal [kolposkopiya kodlar tizimida](CodeSystem-screening-colposcopy-cs.html) faqat SNOMED CT da yo'q ikkita xulosa yangi kodlar bilan qoldi, [qiymatlar to'plamiga](ValueSet-screening-colposcopy-vs.html) esa avval bo'lmagan uchta xulosa qo'shildi. Yuboruvchilar kodni, SNOMED CT qatorlari uchun esa tizimni ham almashtiradi:

| Xulosa | Eski kod | Yangi kod |
|---|---|---|
| NILM (norma) | `scr-colpo-1` | SNOMED CT `373887005` |
| LSIL | `scr-colpo-2` | SNOMED CT `416030007` |
| HSIL | `scr-colpo-3` | SNOMED CT `22725004` |
| Atipik o'zgarish | `scr-colpo-4` | `scrn-0091-00004` |
| ASC-H | - | SNOMED CT `373878001` |
| CIN 1 | - | SNOMED CT `285836003` |
| CIN 2+ | - | `scrn-0091-00007` |

#### Hujjatlashtirish

[Shakllar sharhi](forms-overview.html) Sog'liqni saqlash vazirligining 399-son buyrug'idagi birlamchi tibbiy hujjat shakllarini 11 ta jild va jildlar bo'ylab takrorlanadigan hujjat turlari bo'yicha tartiblaydi, har bir jild uchun sahifa va diagramma bilan. U faqat ingliz tilida.

[066-1-shakl](form-066-1-mapping.html) va [gepatit](hepatitis.html) moslashtirish sahifalaridagi identifikator qatorlari har bir identifikatorning tizimi va turini ko'rsatadi.

Bachadon bo'yni saratoni skriningi so'rovnomasiga javob namunasi endi [example-cervical-screening-response](QuestionnaireResponse-example-cervical-screening-response.html) deb ataladi, chunki eski id paket uchun juda uzun edi.

### Versiya 0.11.1

#### Qo'shildi

Skrining sahifasidagi [Skrining rejalari va takliflari](cervical-breast-cancer-screening.html#screening-plans) bo'limi skrining dasturi bemorni qanday taklif qilishi va uning rejasini yangi profillarsiz, mavjud UZ Core profillarida qanday yuritishini tavsiflaydi. UZ Core ActivityDefinition taklif shabloni bo'ladi (`kind` = `ServiceRequest`, `intent` = `plan`), UZ Core PlanDefinition uni versiyasi bilan biriktiradi, bemorning rejasi esa `intent` = `plan`, skriningga taklif toifasi va bitta dastur identifikatoriga ega UZ Core ServiceRequest dir. Reja holatini MIS boshqaradi: DMED so'rovnoma saqlangach o'z rejasini yakunlaydi, OPV esa rejani skrining bosqichlari davomida faol saqlaydi. DHP natijalarga qarab rejani yakunlangan deb hisoblamaydi.

#### O'zgartirildi

Qo'llanma [UZ Core 0.11.1](https://dhp.uz/fhir/core/changelog.html) asosida yig'iladi, unda ActivityDefinition `kind` ServiceRequest ga ruxsat beradi.

[Screening Pathology Service Request](StructureDefinition-screening-pathology-service-request.html) da `basedOn` 1..1 o'rniga 1..*, [Screening Immunohistochemistry Observation](StructureDefinition-screening-immunohistochemistry-observation.html) da esa 0..1 o'rniga 0..* ga ruxsat beradi, shunda ular ham klinik yo'llanmaga, ham skrining rejasiga havola qila oladi. Mavjud resurslar yaroqliligicha qoladi.

[ScreeningComposition](StructureDefinition-screening-composition.html) iste'moldan chiqarildi (retired). Yangi skrining jarayonlari undan foydalanmaydi, lekin kanonik URL, tuzilma va misollar saqlanadi, shuning uchun OPV hali yuborayotgan hujjatlar tekshiruvdan o'tishda davom etadi.

#### Buzuvchi o'zgarishlar

DMED ning [ko'krak bezi](Questionnaire-BreastCancerScreeningQuestionnaire.html) va [bachadon bo'yni](Questionnaire-CervicalCancerScreeningQuestionnaire.html) saratoni skrining so'rovnomalari `268547008` va `171149006` o'rniga `mserv-0007-00007` va `mserv-0007-00009` dastur identifikatorlariga ega; `268547008` va `171149006` endi faqat OPV skrining dasturlarini bildiradi. Ularning klinik kodlari va ball hisoblash o'zgarmagan.

#### Hujjatlashtirish

[Bachadon bo'yni va ko'krak bezi saratoni skriningi](cervical-breast-cancer-screening.html) sahifasida dastur identifikatori qisqa ro'yxat bilan tushuntirilgan: u qayerda ko'rsatiladi va qanday istisnolar bor, skrining rejasining yozuv bilan bog'lanishi esa alohida diagrammada ko'rsatilgan. Asosiy skrining diagrammasida `basedOn` kardinalliklari tuzatilgan.

### Versiya 0.11.0

#### O'zgartirildi

Qo'llanma [UZ Core 0.11.0](https://dhp.uz/fhir/core/changelog.html) asosida yig'iladi. Uning mos kelmaydigan o'zgarishlaridan bu qo'llanmaga faqat skrining kodlarining olib tashlanishi taalluqli, quyidagi skrining so'rovnomalari esa ulardan SNOMED CT ga o'tib bo'lgan.

Skrining so'rovnomalari endi `Questionnaire.code` ni SNOMED CT da olib yuradi - dastur turi identifikatoridagi konseptning o'zi: [YuIK testoldi ehtimoli](Questionnaire-IhdPretestQuestionnaire.html), [fertillik](Questionnaire-FertilityQuestionnaire.html), [gelmintozlar](Questionnaire-HelminthScreeningQuestionnaire.html), [yurak-qon tomir xavfi](Questionnaire-CVDRiskScreeningQuestionnaire.html), [qandli diabet](Questionnaire-DiabetesScreeningQuestionnaire.html), [ko'krak bezi saratoni](Questionnaire-BreastCancerScreeningQuestionnaire.html), [onkogematologiya](Questionnaire-OncohematologyScreeningQuestionnaire.html) va [bachadon bo'yni saratoni](Questionnaire-CervicalCancerScreeningQuestionnaire.html). Ular avval UZ Core `screening-code-cs` kodini olib yurar edi, UZ Core 0.11.0 uni SNOMED CT foydasiga olib tashlaydi. [Serebrovaskulyar](Questionnaire-CerebrovascularScreeningQuestionnaire.html) so'rovnoma `screening-code-cs#mserv-0007-00003` ni saqlab qoladi, chunki unga mos SNOMED CT konsepti yo'q.

[Skrining dasturi turi](https://dhp.uz/fhir/core/uz/NamingSystem-uzb-health-program.html) identifikatori uchun SNOMED CT kodlari va `mserv-0007-00003` dan tashqari endi uchinchi qiymat ham tavsiflangan - `breast-cervical-unspecified`. Uni OPV (ВПЧ) skrining tizimi ko'krak bezi va bachadon bo'yni saratoni skriningi doirasida yaratilgan, lekin hech bir dasturga biriktirib bo'lmaydigan resursga yozadi: ICD-10 kodi hech bir dastur ro'yxatiga kirmaydigan yoki ikkalasiga ham kiradigan Condition, hamda RSNPMCOiR yoki RSNPMCZMiR filialiga yo'llanma. Bunday resurs dastur turining faqat bitta identifikatoriga ega bo'ladi.

#### Hujjatlar

[Onkologiya](cancer.html) va [gepatit](hepatitis.html) sahifalarida resurslar o'zaro qanday bog'lanishini ko'rsatuvchi diagramma paydo bo'ldi. Boshqa integratsiya sahifalaridagi diagrammalar endi integratsiyaning barcha profillarini o'z ichiga oladi (skriningning yakuniy hujjati ScreeningComposition bundan mustasno), noto'g'ri kardinalliklar tuzatildi. Barcha diagrammalar klinik grafni ko'rsatadi, tashkilotlar, tibbiyot xodimlari va boshqa ishtirokchilarga havolalarsiz.

### Versiya 0.10.0

#### Qo'shildi

[Kanser registri](cancer.html) endi FHIR modeliga ega; model registr ma'lumotlari imkon bergan joyda [mCODE](https://hl7.org/fhir/us/mcode/STU4/) asosida tuzilgan. [Cancer Condition](StructureDefinition-cancer-condition.html) tashxis, registr identifikatori, lateral joylashuv va aniqlanish holatlarini saqlaydi, [Cancer Episode Of Care](StructureDefinition-cancer-episode-of-care.html) davolash kursini birlashtiradi, [Cancer Encounter](StructureDefinition-cancer-encounter.html) esa shu kurs ichidagi tashrifni qayd etadi. Oltita Observation profili o'smaning morfologiyasi va xatti-harakati, differensiallashuv darajasi, metastazlar, TNM toifalari va TNM bosqichini qayd etadi.

Kodlashda ICD-10, ICD-O-3, SNOMED CT va LOINC mavjud bo'lganda ishlatiladi, aniqlanish holati, tasdiqlash usuli va davolash maqsadi kabi registrga xos tushunchalar uchun esa mahalliy kod tizimlari qo'llaniladi. Uchta ConceptMap registrning o'z ma'lumotnoma identifikatorlarini - holat, ICD-10 va ICD-O-3 topografiyasi - DHP kutgan kodlarga o'giradi.

Gepatit registrida ham model bor: [Hepatitis Patient](StructureDefinition-hepatitis-patient.html), [Condition](StructureDefinition-hepatitis-condition.html), [Episode Of Care](StructureDefinition-hepatitis-episode-of-care.html), [Encounter](StructureDefinition-hepatitis-encounter.html), laboratoriya va ultratovush Observation profillari, shuningdek davolash so'rovnomasi uchun [Questionnaire](StructureDefinition-hepatitis-questionnaire.html) va [unga javob](StructureDefinition-hepatitis-questionnaire-response.html) - 0.9.0 da yetkazilgan profillanmagan misollar o'rniga. Yozuvlar `https://dhp.uz/fhir/core/sid/reg/uz/hepatitis` tizimidagi registr identifikatorini olib yuradi. Har bir maydon [gepatit registri sahifasida](hepatitis.html) tavsiflangan.

[066-shakl](form-066-mapping.html) statsionardan chiqarish kartasidagi operatsiya kodi endi ICHI kodi. [Form 066 Surgical Procedure](StructureDefinition-form-066-surgical-procedure.html) jarrohlik amaliyotlari bo'limi havola qiladigan Procedure ni profillaydi va `Procedure.code` ni [ICHI Codes Accepted by DMED](ValueSet-dmed-ichi-vs.html) ga bog'laydi. Ilgari bo'lim har qanday Procedure ni qabul qilardi.

[ICHI Codes Accepted by DMED](ValueSet-dmed-ichi-vs.html) DMED da mavjud 6 853 kodni sanab o'tadi: JSST hozir nashr etadigan 9 428 o'zak koddan 6 176 tasi va JSST keyinchalik olib tashlagan 677 kod. Olib tashlanganlari [kod tizimida](https://dhp.uz/fhir/core/CodeSystem-who-ichi.html) `inactive` deb belgilangan va bu yerda qabul qilinadi - shunda DMED da allaqachon mavjud yozuvlar validatsiyadan o'tadi, ammo kelgusida ulardan foydalanmaslik kerak. Platforma o'zi kodlaydigan protsedura UZ Core dagi [ICHI Codes](https://dhp.uz/fhir/core/ValueSet-ichi-vs.html) dan olinadi.

[YuIK testoldi ehtimoli bo'yicha xavf kategoriyalari](CodeSystem-ihd-risk-category-cs.html) endi shu yerda e'lon qilinadi. [YuIK testoldi ehtimoli so'rovnomasi](Questionnaire-IhdPretestQuestionnaire.html) xavf kategoriyasi savoliga javoblarda ulardan allaqachon foydalanardi, biroq UZ Core ning hech bir relizida mavjud bo'lmagan UZ Core kanonik URL manzili ostida.

#### O'zgartirildi

Qo'llanma [UZ Core 0.10.0](https://dhp.uz/fhir/core/changelog.html) asosida yig'iladi: unda 066-shaklga kerak bo'lgan ICHI kod tizimi nashr etiladi va `Procedure.code` bog'lanishi extensible darajasiga yumshatiladi.

[Qandli diabet](Questionnaire-DiabetesScreeningQuestionnaire.html), [onkogematologiya](Questionnaire-OncohematologyScreeningQuestionnaire.html), [ko'krak bezi saratoni](Questionnaire-BreastCancerScreeningQuestionnaire.html), [bachadon bo'yni saratoni](Questionnaire-CervicalCancerScreeningQuestionnaire.html) va [fertillik](Questionnaire-FertilityQuestionnaire.html) so'rovnomalari endi UZ Core `screening-code-cs` dan olingan `Questionnaire.code` ga ega, qolgan to'rtta skrining so'rovnomasidagi kabi.

[Bepushtlik aniqlangan fertillik so'rovnomasi javobi](QuestionnaireResponse-example-fertility-questionnaire-response-infertility.html) XKT-10 bo'yicha ikkita tashxisni ko'rsatadi; ularning har biri alohida Condition sifatida qayd etilgan ([birinchi](Condition-example-fertility-infertility-condition.html), [ikkinchi](Condition-example-fertility-infertility-condition-2.html)) va ularning `evidence` maydoni shu javobga havola qiladi.

[Qandli diabet](Questionnaire-DiabetesScreeningQuestionnaire.html) va [yurak-qon tomir xavfi](Questionnaire-CVDRiskScreeningQuestionnaire.html) so'rovnomalari endi ballarni o'zlarida haqiqatan mavjud bo'lgan javoblar bo'yicha hisoblaydi. Qandli diabet so'rovnomasi yosh, bel o'lchami va oilaviy anamnezni hech bir javob variantida bo'lmagan kodlar bilan solishtirardi, shuning uchun bu savollar doim 0 ball berardi; yurak-qon tomir xavfi so'rovnomasi tamaki iste'molini eskirgan mahalliy kod bilan solishtirardi, shuning uchun chekuvchilar JSST/XGJ jadvalining chekmaydiganlar qismidan qidirilardi. Javoblar o'zgarmagan.

Barcha artefakt versiyalari `MAJOR.MINOR.PATCH` ko'rinishida. [Qandli diabet skriningi so'rovnomasi](Questionnaire-DiabetesScreeningQuestionnaire.html) va [skrining so'rovi shabloni](Questionnaire-screening-intake-template.html) versiyalarini `1.0` va `1.1` deb e'lon qilardi; endi ular `1.0.0` va `1.1.0` ni e'lon qiladi.

Har bir so'rovnoma endi o'zi tegishli integratsiyani `program` qo'llanish kontekstida ko'rsatadi: to'qqizta skrining so'rovnomasi va gepatit so'rovnomasida u yo'q edi, shuning uchun ular [so'rovnomalar](forms.html) sahifasida guruhsiz qolardi. [Integration Area](CodeSystem-integration-area-cs.html) ga `hepatitis` kodi qo'shildi, `screening` esa endi faqat bachadon bo'yni va ko'krak bezi saratoni skriningini emas, butun skrining xizmatini qamrab oladi.

#### Muhim o'zgarishlar

Skrining identifikator tizimlari endi `https://dhp.uz/fhir/core/sid/{namespace}/{country}/{type}` shabloniga amal qiladi. Ulardan ikkitasida nomlar maydoni segmenti yo'q edi, jamoat salomatligi holati identifikatori esa tashkilotlarni emas, holatlarni identifikatsiya qilsa-da, tashkilotlar nomlar maydonida joylashgan edi. Yozuvlar va holatlar `doc` nomlar maydoniga, dastur turi esa har qanday sog'liqni saqlash dasturi o'z qiymati bilan qayta foydalanishi mumkin bo'lgan umumiy `prg` dastur tizimiga ko'chirildi. Identifikator qiymatlari o'zgarmaydi; yuboruvchilar tizimni almashtiradi:

| Identifikator | Avvalgi tizim | Yangi tizim |
|---|---|---|
| [Skrining yozuvi](NamingSystem-screening-identifier-system.html) | `https://dhp.uz/fhir/core/sid/uz/screening` | `https://dhp.uz/fhir/core/sid/doc/uz/screening` |
| [Jamoat salomatligi holati](NamingSystem-ScreeningPublicHealthCaseNamingSystem.html) | `https://dhp.uz/fhir/core/sid/org/uz/screening` | `https://dhp.uz/fhir/core/sid/doc/uz/screening-case` |
| [Skrining dasturi turi](https://dhp.uz/fhir/core/uz/NamingSystem-uzb-health-program.html) | `https://dhp.uz/fhir/core/sid/uz/screening-program-type` | `https://dhp.uz/fhir/core/sid/prg/uz/program` |

O'zbekiston JSHSHIR nom tizimi olib tashlandi. JSHSHIR - UZ Core allaqachon `https://dhp.uz/fhir/core/sid/pid/uz/ni` sifatida belgilagan milliy identifikator; uni `https://dhp.uz/fhir/core/sid/uz/pinfl` o'rniga shu tizimda yuboring.

Fertillik so'rovnomasining `infertility-icd-diagnosis` savoli endi erkin matnli `string` o'rniga XKT-10 ga bog'langan va takrorlanuvchi `coding` turiga ega. Javoblar `valueString` o'rniga har bir tashxis uchun bittadan `valueCoding` yuborishi kerak.

YuIK xavf kategoriyalarining `low`, `medium` va `high` kodlari saqlanadi, ammo ularning tizimi `https://terminology.dhp.uz/fhir/core/CodeSystem/ihd-risk-category-cs` dan `https://terminology.dhp.uz/fhir/integrations/CodeSystem/ihd-risk-category-cs` ga o'zgaradi.

### Versiya 0.9.0

#### Qo'shildi

DMed foydalanadigan to'qqizta skrining so'rovnomasi ta'riflar sifatida nashr etildi: [yurak-qon tomir kasalliklari xavfi](Questionnaire-CVDRiskScreeningQuestionnaire.html), [tserebrovaskulyar patologiya](Questionnaire-CerebrovascularScreeningQuestionnaire.html), [qandli diabet](Questionnaire-DiabetesScreeningQuestionnaire.html), [YuIK testoldi ehtimoli](Questionnaire-IhdPretestQuestionnaire.html), [onkogematologiya](Questionnaire-OncohematologyScreeningQuestionnaire.html), [ko'krak bezi saratoni](Questionnaire-BreastCancerScreeningQuestionnaire.html), [bachadon bo'yni saratoni](Questionnaire-CervicalCancerScreeningQuestionnaire.html), [gelmintozlar](Questionnaire-HelminthScreeningQuestionnaire.html) va [fertillik](Questionnaire-FertilityQuestionnaire.html). Har biri javoblarni SDC dagi `calculatedExpression` orqali hisoblaydi va yig'indini xavf toifasiga - [ko'krak bezi saratoni](CodeSystem-breast-cancer-risk-category-cs.html), [tserebrovaskulyar patologiya](CodeSystem-cerebrovascular-risk-category-cs.html), [yurak-qon tomir kasalliklari](CodeSystem-cvd-risk-category-cs.html) va [qandli diabet](CodeSystem-diabetes-risk-category-cs.html) - joylashtiradi, toifa esa tavsiya etiladigan kuzatuvni belgilaydi. Yurak-qon tomir xavfi so'rovnomasi va uning xavf toifalari UZ Core 0.9.0 dan bu yerga ko'chirildi.

Ular uchun javoblar terminologiyasi tserebrovaskulyar so'rovnomaning [arterial bosim](CodeSystem-cerebrovascular-blood-pressure-status-cs.html), [xolesterin](CodeSystem-cerebrovascular-cholesterol-status-cs.html), [qandli diabet](CodeSystem-cerebrovascular-diabetes-status-cs.html), [yurak kasalliklari](CodeSystem-cerebrovascular-heart-condition-cs.html), [oilaviy anamnez](CodeSystem-cerebrovascular-family-history-cs.html), [chekish](CodeSystem-cerebrovascular-smoking-status-cs.html), [alkogol va stress](CodeSystem-cerebrovascular-alcohol-stress-level-cs.html) hamda [jismoniy faollik](CodeSystem-cerebrovascular-physical-activity-cs.html) javoblarini, [YuIK da ko'krak og'rig'i turini](CodeSystem-ihd-chest-pain-type-cs.html), shuningdek [qandli diabet](ValueSet-screening-diabetes-vs.html), [tamaki iste'moli](ValueSet-cvd-tobacco-use-vs.html), [bachadon bo'yni saratoni](ValueSet-cervical-cancer-screening-questionnaire-vs.html) va [fertillik](ValueSet-fertility-questionnaire-vs.html) javoblarining qiymatlar to'plamlarini qamrab oladi; oxirgi uchtasi SNOMED CT da kodlangan va o'zbekcha belgilarga ega.

Bitta skrining dasturiga tegishli resurslar endi yangi [skrining dasturi turi](https://dhp.uz/fhir/core/uz/NamingSystem-uzb-health-program.html) nom tizimidan identifikator olib yuradi, uning qiymati dasturning SNOMED CT kodidir. Uni ham DMed, ham OPV (ВПЧ) skrining tizimi klinik va ish jarayoni resurslariga yozadi, Patient, Practitioner va PractitionerRole ga esa yozmaydi.

Patomorfologik xulosa SNOMED CT qamramagan mahalliy kodlar bilan to'ldirildi: [bachadon bo'yni gistologiyasi morfologiyasi](CodeSystem-screening-cervical-histology-morphology-cs.html) kichik turlari, [bachadon bo'yni](CodeSystem-screening-cervical-material-type-cs.html) va [ko'krak bezi sitologiyasi](CodeSystem-screening-breast-cytology-material-type-cs.html) material turlari hamda [ko'krak beziga jarrohlik amaliyoti turlari](CodeSystem-screening-breast-surgical-procedure-type-cs.html). [Ko'krak bezi o'smasining gistologik turi](ValueSet-screening-breast-histologic-type-vs.html) sakkizta kichik tur bilan kengaydi.

Skrining so'rovnomalari endi o'zi qaysi integratsiyadan kelganini `program` foydalanish kontekstida, [integratsiya sohasi](ValueSet-integration-area-vs.html) kodi bilan ko'rsatadi: `GET [base]/Questionnaire?context-type-value=program$https://terminology.dhp.uz/fhir/integrations/CodeSystem/integration-area-cs|screening` so'rovi bitta xizmatning shakllarini qaytaradi, [so'rovnomalar](forms.html) sahifasi esa shakllar ro'yxatini xuddi shunday guruhlaydi.

#### O'zgartirildi

Mos tushuncha mavjud bo'lgan hamma joyda mahalliy kodlar SNOMED CT kodlari bilan almashtirildi, mahalliy kod tizimlariga esa qoldiq qoldirildi: [qindan ajralma turida](ValueSet-screening-vaginal-discharge-type-vs.html) rang va konsistensiyaning to'rtta qo'shma tavsifi, [siyish xususiyatida](ValueSet-screening-urination-characteristic-vs.html) bitta kod, [semizlik darajasida](ValueSet-screening-obesity-degree-vs.html) IV daraja va [umumiy holatda](ValueSet-screening-general-condition-vs.html) «nisbatan qoniqarli»; [qo'ltiq osti](ValueSet-screening-ultrasound-axillary-node-status-vs.html) va [intramammar limfa tugunlari holati](ValueSet-screening-ultrasound-intramammary-node-status-vs.html) endi butunlay SNOMED CT dan.

Qiymatlar to'plamlari manba shakllarga yetishmagan javoblar bilan kengaytirildi: [ko'krak bezini paypaslash bahosi](ValueSet-screening-breast-palpation-assessment-vs.html) va [homiladorlik yakunida](ValueSet-screening-pregnancy-outcome-vs.html) bittadan SNOMED CT tushunchasi, [retromammar bo'shliq](CodeSystem-screening-ultrasound-retromammary-space-cs.html) va [teri osti yog' qatlamida](CodeSystem-screening-ultrasound-subcutaneous-fat-cs.html) «o'zgarmagan» va «yaqqol ifodalangan», [tana sohasi](CodeSystem-screening-body-site-cs.html) va [diagnostik muolajalar](CodeSystem-screening-diagnostic-procedure-cs.html) to'ldiruvchilarida oltita belgi.

[Skrining laboratoriya tekshiruvlari](CodeSystem-screening-laboratory-cs.html) ning LOINC to'ldiruvchisi endi 2.82 o'rniga 2.82.0 versiyasini e'lon qiladi.

Gepatit bilan og'rigan bemor misolidan fuqarolik olib tashlandi: UZ Core dagi `iso-3166-2-vs` `urn:iso:std:iso:3166` ga majburiy to'ldiruvchini e'lon qiladi, ammo uni hech bir FHIR paketi yetkazib bermaydi, shuning uchun validator bu to'plamga bog'langan har qanday misolni rad etadi. core dagi qiymatlar to'plami tuzatilgach, fuqarolik qaytariladi.

Qo'llanma endi [UZ Core 0.9.0](https://dhp.uz/fhir/core/changelog.html) asosida yig'iladi. Uning mos kelmaydigan o'zgarishlaridan birortasi ham bu qo'llanmaga taalluqli emas.

#### Mos kelmaydigan o'zgarishlar

[Screening Composition](StructureDefinition-screening-composition.html), [DiagnosticReport](StructureDefinition-screening-diagnostic-report.html), [DocumentReference](StructureDefinition-screening-document-reference.html), [Observation](StructureDefinition-screening-observation.html) va [ServiceRequest](StructureDefinition-screening-service-request.html) profillarida `meta` va `meta.source` endi 1..1 va Must Support, invariant esa resursni yaratgan tizimni ko'rsatuvchi `https://dhp.uz/fhir/source/screening` yoki `https://dhp.uz/fhir/source/dmed` qiymatini talab qiladi. Mavjud misollar uni qo'shishi shart.

[Skrining rollari](CodeSystem-screening-roles-cs.html) dagi akusher-ginekolog kodi `his_centre_obstetrics_gynecology_obstetrician_gynecologist` dan `his_centre_obgyn_obstetrician_gynecologist` ga qisqartirildi.

SNOMED CT qamrab olgan mahalliy kodlar olib tashlandi va ularni qayta ifodalash kerak: `scrn-0019-00003`, `scrn-0019-00005`, `scrn-0019-00006` va `scrn-0019-00008` (qindan ajralma), `scrn-0016-00001`, `scrn-0016-00002` va `scrn-0016-00003` (siyish), `scrn-0048-00001` va `scrn-0048-00002` (qo'ltiq osti limfa tugunlari holati). [Semizlik darajasi](ValueSet-screening-obesity-degree-vs.html) ham ruxsat etilgan SNOMED CT tushunchalarini `162864005` va `83911000119104` dan `443371000124107`, `443381000124105` va `819948005` ga o'zgartirdi.

#### Hujjatlar

[Skrining](cervical-breast-cancer-screening.html), [sil kasalligi](dhis-tuberculosis.html), [narkologiya](narcology.html), [psixiatriya](psychiatry.html) va [kasallik varaqasi](sick-leave.html) sahifalari endi resurs modeli diagrammasi bilan boshlanadi - uchala tilning har birida.

«Shakllar» menyu bandi va sahifa sarlavhasi «So'rovnomalar» ga o'zgartirildi.

### Versiya 0.8.0

#### Qo'shildi

##### Narkologiya

Endi [narkologiya registri](narcology.html) qamrab olingan. [Narcology EpisodeOfCare](StructureDefinition-narcology-episode-of-care.html) - bu bemorning ro'yxatga olinishi bo'lib, u joylashtirilgan dinamik kuzatuv guruhini olib yuradi, [Narcology Observation](StructureDefinition-narcology-observation.html) - vrachlar-maslahat komissiyasining qarori, [Narcology and Psychiatry Flag](StructureDefinition-narcology-psychiatry-flag.html) esa - bemorni davolashdan oldin tibbiyot xodimi bilishi shart bo'lgan registr ma'lumotlari, masalan ijtimoiy xavflilik yoki majburiy davolash. Kuzatuv guruhlari [epizod turi guruhlari](ValueSet-narcology-psychiatry-episode-of-care-type-group-vs.html) bilan, bayroqlar esa [registr bayrog'i](ValueSet-narcology-psychiatry-registry-flag-vs.html) va [bayroq holati](https://dhp.uz/fhir/core/uz/ValueSet-flag-status-vs.html) kodlari bilan kodlanadi; bu tizimlarning har biri SNOMED CT ga solishtirilgan: [tur guruhlari](ConceptMap-narcology-psychiatry-episode-of-care-type-group-to-snomed.html), [registr bayroqlari](ConceptMap-narcology-psychiatry-registry-flag-to-snomed.html) va [resurs turlari](ConceptMap-type-resource-to-snomed.html).

##### Psixiatriya

[Psixiatriya registri](psychiatry.html) xuddi shu modelga amal qiladi hamda o'sha terminologiya va o'sha Flag profilidan foydalanadi. [Psychiatry EpisodeOfCare](StructureDefinition-psychiatry-episode-of-care.html) ro'yxatga olishni, uning xizmat turini va kuzatuv guruhini, [Psychiatry Condition](StructureDefinition-psychiatry-condition.html) tashxisni, [Psychiatry Commission Observation](StructureDefinition-psychiatry-commission-observation.html) esa komissiya xulosasini olib yuradi. Ro'yxatga olishlar [narkologiya](NamingSystem-narko-identifier.html) va [psixiatriya](NamingSystem-psychiatry-identifier.html) registrlarining nom tizimlari orqali identifikatsiyalanadi.

##### Bachadon bo'yni va ko'krak bezi saratoni skriningi

Skrining integratsiyasi sezilarli darajada yaxshilandi. U endi patomorfologik yo'lni boshidan oxirigacha qamrab oladi: [Screening Pathology Service Request](StructureDefinition-screening-pathology-service-request.html) tekshiruvni buyuradi va buyurtma tafsilotlarida qanday material yuborilayotganini ko'rsatadi; [Screening Breast Biopsy Service Request](StructureDefinition-screening-breast-biopsy-service-request.html) va [Screening Breast Biopsy Procedure](StructureDefinition-screening-breast-biopsy-procedure.html) biopsiyaning o'zini, [Screening Specimen](StructureDefinition-screening-specimen.html) esa olingan materialni tavsiflaydi. Natijalar [ko'krak bezi gistologiyasi](StructureDefinition-screening-breast-histology-observation.html), [bachadon bo'yni gistologiyasi](StructureDefinition-screening-cervical-histology-observation.html), [ko'krak bezi sitologiyasi](StructureDefinition-screening-breast-cytology-observation.html) va [immunogistokimyo](StructureDefinition-screening-immunohistochemistry-observation.html) kuzatuvlari sifatida qaytadi, [Screening Special Treatment Observation](StructureDefinition-screening-special-treatment-observation.html) esa material olinishidan oldin bemor olgan davolashni qayd etadi.

Ko'krak bezini tasvirlash endi erkin matn emas, balki tuzilgan ko'rinishda: [Screening Mammography Observation](StructureDefinition-screening-mammography-observation.html) va [Screening Breast Ultrasound Observation](StructureDefinition-screening-breast-ultrasound-observation.html) butun ko'krak bezi parametrlarini va o'choqli hosilaning xususiyatlarini komponentlar sifatida yozadi.

Skrining sikli endi hujjat sifatida nashr etilishi mumkin. [Screening Composition](StructureDefinition-screening-composition.html) so'rovnoma javoblarini, har bir bosqich natijalarini va yakuniy tashxisni yuklab olinadigan xulosaga jamlaydi va u misol [hujjat-Bundle](Bundle-screening-composition-document-example.html) sifatida taqdim etiladi. So'rovnomalarning o'zi javob misollari bilan ta'riflar sifatida nashr etilgan: [ko'krak bezi saratoni xavfi](Questionnaire-screening-breast-risk.html), [bachadon bo'yni saratoni xavfi](Questionnaire-screening-cervical-risk.html) va [ayol ko'rigi](Questionnaire-screening-woman-exam.html) shakli.

Oltmishta kod tizimi va bir yuz oltita qiymatlar to'plami bularning barchasi uchun zarur terminologiyani ta'minlaydi. Ko'krak bezi UTT tavsifida har bir qayd etiladigan parametr uchun alohida qiymatlar to'plami bor - [ACR bo'yicha ko'krak bezi tarkibi](ValueSet-screening-ultrasound-acr-composition-vs.html) va [fibroglandulyar to'qima exogenligi](ValueSet-screening-ultrasound-fibroglandular-echogenicity-vs.html) dan tortib hosilaning [shakli](ValueSet-screening-ultrasound-lesion-shape-vs.html), [konturi](ValueSet-screening-ultrasound-lesion-contour-vs.html), [exogenligi](ValueSet-screening-ultrasound-lesion-echogenicity-vs.html), [yo'nalishi](ValueSet-screening-ultrasound-lesion-orientation-vs.html) va [vaskulyarizatsiyasi](ValueSet-screening-ultrasound-lesion-vascularization-vs.html) orqali [qo'ltiq osti](ValueSet-screening-ultrasound-axillary-node-status-vs.html) va [regionar limfa tugunlari holati](ValueSet-screening-ultrasound-regional-node-status-vs.html) gacha. Patomorfologik xulosani [ko'krak bezi o'smasining gistologik turi](ValueSet-screening-breast-histologic-type-vs.html), [bachadon bo'yni gistologiyasidagi differensiatsiya darajasi](ValueSet-screening-cervical-histologic-grade-vs.html), patologik [T](ValueSet-screening-pathological-t-vs.html), [N](ValueSet-screening-pathological-n-vs.html) va [M](ValueSet-screening-pathological-m-vs.html) bosqichlari, [rezeksiya chekkasi holati](ValueSet-screening-resection-margin-status-vs.html), [limfovaskulyar invaziya](ValueSet-screening-histology-lymphovascular-invasion-vs.html), [immunogistokimyo bo'yicha HER2 bali](ValueSet-screening-her2-ihc-score-vs.html), [p16 natijasi](ValueSet-screening-p16-result-vs.html) va [Yokogama toifasi](ValueSet-screening-yokohama-category-vs.html) qamrab oladi. Ginekologik ko'rikning o'z to'plamlari bor, ular orasida [bachadon bo'yni holati](ValueSet-screening-cervix-condition-vs.html), [qindan ajralmalar](ValueSet-screening-vaginal-discharge-type-vs.html) va [qin devorlari prolapsi](ValueSet-screening-vaginal-wall-prolapse-vs.html), xavfni baholash so'rovnomalarining har bir savoli uchun esa javoblar qiymatlar to'plami mavjud.

To'rtta nom tizimi Skrining almashadigan identifikatorlarni tavsiflaydi - so'rovnoma ta'rifiga beriladigan [so'rovnoma identifikatori](NamingSystem-ScreeningQuestionnaireIdNamingSystem.html) va [so'rovnoma kodi](NamingSystem-ScreeningQuestionnaireCodeNamingSystem.html), [jamoat salomatligi holati](NamingSystem-ScreeningPublicHealthCaseNamingSystem.html) identifikatori va [025-shakl](NamingSystem-ScreeningForm025IdNamingSystem.html) ning manba identifikatori, - ular bilan birga O'zbekiston JSHSHIR uchun nom tizimi qo'shildi.

#### O'zgartirildi

[Screening DiagnosticReport](StructureDefinition-screening-diagnostic-report.html) endi `supportingInfo` ni Must Support deb belgilaydi, shunda patomorfologik xulosa material olinishidan oldin bemor olgan davolashni o'z natijalari yonida, ularni buyurgan so'rovda emas, olib yura oladi.

[Skriningdagi lokalizatsiyalar](CodeSystem-screening-body-site-cs.html) va [diagnostik muolajalar](CodeSystem-screening-diagnostic-procedure-cs.html) uchun SNOMED CT qo'shimchalari ko'krak bezi so'rg'ichi va gistologik tekshirish uchun nomlar oldi, [skrining kuzatuv kodlari](ValueSet-screening-observation-codes-vs.html) esa endi ko'krak bezi sitologiyasi natijasi kodini ham qabul qiladi. Skriningdagi lokalizatsiyalar qo'shimchasi to'ldirilayotgan SNOMED CT versiyasi sifatida FHIR versiyasi bo'lmish 5.0.0 ni e'lon qilar edi; endi u boshqa SNOMED CT qo'shimchalari kabi SNOMED CT ning 2026.1.0 relizini e'lon qiladi.

#### Buzuvchi o'zgarishlar

Qo'llanma endi [UZ Core 0.8.0](https://dhp.uz/fhir/core/changelog.html) asosida qurilgan, u esa o'zining buzuvchi o'zgarishlariga ega. Ulardan uchtasi ushbu qo'llanmaga taalluqli: [130-shakl](form-130-mapping.html) dagi laboratoriya so'rovi endi UZ Core ServiceRequest ga mos keladi, uning kanonik manzili `https://dhp.uz/fhir/core/StructureDefinition/uz-core-servicerequest-laboratory` dan `https://dhp.uz/fhir/core/StructureDefinition/uz-core-servicerequest` ga ko'chdi; UZ Core PractitionerRole dagi `code` majburiy bo'ldi, shuning uchun ushbu qo'llanma orqali almashinadigan har bir PractitionerRole lavozim kodini olib yurishi shart; qamrov turi kodlari esa qayta raqamlandi, shuning uchun Coverage dagi `dtsj-treated-case` endi `covtp-0001-00001`. Qolganlari UZ Core o'zgarishlar jurnalida keltirilgan.

Ko'krak bezi topilmalarining mahalliy kod tizimi, uning SNOMED CT qo'shimchasi va ular orasidagi ConceptMap olib tashlandi. [Mammografiya topilmalari](ValueSet-screening-breast-finding-vs.html) ilgari butun SNOMED CT ni va makrokalsinatlar uchun bitta mahalliy kodni qabul qilar edi; endi to'plam amalda qayd etiladigan to'qqizta SNOMED CT tushunchasini sanab o'tadi. `https://terminology.dhp.uz/fhir/integrations/CodeSystem/screening-breast-finding-cs` ostida yozilgan topilmalar SNOMED CT da qayta ifodalanishi kerak, bu to'qqiztadan tashqaridagi SNOMED CT tushunchasi esa endi validatsiyadan o'tmaydi.

#### Hujjatlashtirish

Bosh sahifada endi [versiyalar qanday identifikatsiyalanishi](index.html) bayon etilgan: artefaktlar qo'llanma versiyasini olib yuradi, uning katta va kichik versiyalari qo'llanma asoslangan UZ Core reliziga ergashadi, tarjima qo'shimchalari esa buning o'rniga o'zi to'ldirayotgan kod tizimining versiyasini olib yuradi.

### Versiya 0.7.0

DHP Integrations IG ning birinchi nashr etilgan relizi. Raqamlash 0.7.0 dan boshlanadi, chunki qo'llanma versiyasi u asoslangan [UZ Core](https://dhp.uz/fhir/core/) relizi bilan mos kelishi kerak. Taqqoslash uchun oldingi reliz yo'q, shuning uchun ushbu yozuv qo'llanma tarkibini tavsiflaydi.

#### Klinik hujjatlar

Sog'liqni saqlash vazirligining to'rtta shakli FHIR hujjatlari sifatida profillangan: [011-shakl, gemodializ seansi](StructureDefinition-form-011-hemodialysis-composition.html), [066-shakl, statsionardan chiqqan bemorning statistik kartasi](StructureDefinition-form-066-hospital-discharge-composition.html), [066-1-shakl, psixiatriya (narkologiya) statsionaridan chiqqan bemorning statistik kartasi](StructureDefinition-form-066-1-psychiatric-discharge-composition.html) va [130-shakl, laboratoriya tekshiruvlari natijalari](StructureDefinition-form-130-laboratory-test-results-composition.html). Har biri uchun namunaviy hujjat-Bundle va qog'oz shaklning har bir maydonini FHIR elementiga bog'laydigan moslashtirish sahifasi mavjud: [011-shakl](form-011-mapping.html), [066-shakl](form-066-mapping.html), [066-1-shakl](form-066-1-mapping.html) va [130-shakl](form-130-mapping.html).

[Hujjat toifalari va identifikatorlari](document-categories.html) sahifasi hujjatlar qanday tasniflanishini - Sog'liqni saqlash vazirligi shakl raqamlarini o'z ichiga olgan [hujjat toifasi](CodeSystem-document-category-cs.html) kod tizimi orqali - hamda rasmiy [shakl raqamlari](NamingSystem-doc-form-number.html) va [shablon raqamlari](NamingSystem-doc-template-number.html) alohida nusxa identifikatorlari bilan birga qanday qayd etilishini tushuntiradi. [Klinik hujjat hayotiy sikli](document-statuses.html) sahifasi qo'llanadigan Composition holatlarini va ular orasidagi o'tishlarni bayon qiladi.

[UZ Core Encounter 066](StructureDefinition-uz-core-encounter-066.html) profili bemor kasalxonaga yotqizilishidan oldin qayerdan kelganini qayd etuvchi [qabul manbai](StructureDefinition-admission-origin.html) kengaytmasini qo'shadi. [Tashxis roli](CodeSystem-diagnosis-role-integration.html) kod tizimi ushbu shakllar ajratadigan rollarni qamrab oladi: yo'llagan muassasa tashxisi va qabuldagi tashxisdan tortib asosiy, raqobatlashuvchi, yondosh va fon tashxislari orqali o'lim bilan bog'liq rollargacha.

#### Sil kasalligi (DHIS)

DHIS dagi sil kasalligi ma'lumotlari hujjatlar sifatida emas, alohida resurslar sifatida almashiladi va [sil kasalligi integratsiyasi](dhis-tuberculosis.html) sahifasida maydonma-maydon moslashtirilgan. [DHIS Condition](StructureDefinition-dhis-condition.html) tashxisni saqlaydi, [DHIS Episode of Care](StructureDefinition-dhis-episode-of-care.html) bemorning tashxisi, davolanishi va kuzatuvini birlashtiradi, [DHIS Specimen](StructureDefinition-dhis-specimen.html) laboratoriya tekshiruvi uchun olingan materialni tavsiflaydi, [DHIS Observation](StructureDefinition-dhis-observation.html) esa tekshiruv natijalarini saqlaydi va [balg'am surtmasi mikroskopiyasi](StructureDefinition-dhis-observation-microscopy.html) (bakterial yuklama darajasi bilan), [ko'krak qafasi rentgenogrammasi natijalari](StructureDefinition-dhis-observation-xray.html) va [OIV ko-infeksiyasi natijalari](StructureDefinition-dhis-observation-hiv.html) profillariga ixtisoslashadi.

Manba tizim ishlatadigan kodlar kod tizimlari sifatida nashr etilgan - [tashxislar](CodeSystem-dhis-condition-code-cs.html), [tekshiruv kodlari](CodeSystem-dhis-observation-code-cs.html), [komponentlar](CodeSystem-dhis-observation-component-code-cs.html), [natijalar](CodeSystem-dhis-observation-codeable-concept-cs.html), [usullar](CodeSystem-dhis-observation-method-cs.html), [namuna turlari](CodeSystem-specimen-type-cs.html), [namuna xususiyatlari](CodeSystem-specimen-feature-type-cs.html) va [dorilarga sezgirlik](CodeSystem-tb-drug-sensitivity-cs.html) - va qabul qiluvchilar mahalliy kodlarga bog'liq bo'lib qolmasligi uchun har biri standartga moslashtirilgan: [tashxislar](ConceptMap-dhis-tuberculosis-to-snomed.html), [natijalar](ConceptMap-dhis-observation-result-to-snomed.html), [namuna turlari](ConceptMap-specimen-type-conceptmap.html) va [namuna xususiyatlari](ConceptMap-specimen-feature-type-to-snomed.html) SNOMED CT ga, [diagnostik tekshiruvlar](ConceptMap-dhis-observation-tuberculosis-code.html) va [dorilarga sezgirlik komponentlari](ConceptMap-dhis-observation-component-to-loinc.html) LOINC ga.

#### Bachadon bo'yni va ko'krak bezi saratoni skriningi

[Skrining integratsiyasi](cervical-breast-cancer-screening.html) sahifasi bachadon bo'yni saratoni skriningi va ko'krak bezi saratonini erta aniqlash tizimini FHIR ga moslashtiradi. [Screening Patient](StructureDefinition-screening-patient.html) va [Screening Practitioner](StructureDefinition-screening-practitioner.html) UZ Core profillari asosida qurilgan; [Screening ServiceRequest](StructureDefinition-screening-service-request.html) - tekshiruvlarga yo'llanmalarni; [Screening Observation](StructureDefinition-screening-observation.html) - natijalar va biometrik o'lchovlarni; [Screening DiagnosticReport](StructureDefinition-screening-diagnostic-report.html) - mammografiya, sitologiya va kolposkopiya bo'yicha yakuniy xulosalarni; [Screening DocumentReference](StructureDefinition-screening-document-reference.html) - rozilik shakllari va bayonnomalarni.

Natijalar [BI-RADS](CodeSystem-screening-birads-cs.html), [bachadon bo'yni sitologiyasi](CodeSystem-screening-cervical-cytology-cs.html), [kolposkopiya](CodeSystem-screening-colposcopy-cs.html), [OPV](CodeSystem-screening-hpv-cs.html), [transformatsiya zonasi](CodeSystem-screening-transformation-zone-cs.html), mammografiya topilmalari, [ko'krak bezi zichligi](CodeSystem-screening-breast-form-cs.html), [tasvir sifati](CodeSystem-screening-image-quality-cs.html) va [ko'krak bezi kvadranti](CodeSystem-screening-breast-quadrant-cs.html) kodlari bilan kodlanadi; oxirgisi topilmani joylashtiruvchi [ko'krak bezi kvadranti kengaytmasi](StructureDefinition-breast-quadrant.html) orqali ishlatiladi. ConceptMap lar ko'krak bezi topilmalari, [bachadon bo'yni sitologiyasi](ConceptMap-screening-cervical-cytology-to-snomed.html), [kolposkopiya](ConceptMap-screening-colposcopy-to-snomed.html) va [OPV](ConceptMap-screening-hpv-to-snomed.html) natijalarini SNOMED CT ga, dasturning o'z [mutaxassis rollarini](CodeSystem-screening-roles-cs.html) esa [milliy rollarga](ConceptMap-screening-roles-to-national.html) o'giradi.

#### Mehnatga layoqatsizlik varaqasi

[Mehnatga layoqatsizlik varaqasi](sick-leave.html) sahifasi varaqa qanday ifodalanishini tavsiflaydi. [Sick Leave CarePlan](StructureDefinition-sick-leave-careplan.html) - bu holatning o'zi, [Sick Leave Observation](StructureDefinition-sick-leave-observation.html) CarePlan ga sig'maydigan atributlarni saqlaydi, [Sick Leave RelatedPerson](StructureDefinition-sick-leave-related-person.html) esa o'zining [tug'ilgan sana kengaytmasi](StructureDefinition-relatedperson-birthdate.html) bilan oila a'zosiga qarash uchun berilgan varaqalarni qamrab oladi. Kengaytmalar [ish jarayoni holati](StructureDefinition-care-for-workflow-status.html) va uning [amal qilish davrlari bilan tarixini](StructureDefinition-care-for-status-history.html), [tashxisdan foydalanish turini](StructureDefinition-care-for-diagnosis-use.html) hamda varaqa kimga qarash uchun berilganini ko'rsatuvchi [bog'liq shaxsni](StructureDefinition-care-for-related-person.html) qayd etadi.

Yordamchi terminologiya varaqaning [toifasini](CodeSystem-sick-leave-category-cs.html) (oddiy, bolaga qarash uchun, ta'lim olayotgan shaxslar uchun, mastlik holatida berilgan), holat qayd etadigan [kuzatuv komponentlarini](CodeSystem-sick-leave-component-cs.html), nogironlik guruhini aniqlashni ham o'z ichiga olgan [xulosalarini](CodeSystem-conclusions-cs.html), holat [sababini](CodeSystem-care-plan-reason-cs.html), bemorning [shahar yoki qishloq](CodeSystem-care-plan-belonging-cs.html) aholisiga tegishliligini, holat o'tadigan [mahalliy holatlarni](CodeSystem-care-plan-status-local-cs.html), [rejim buzilishlarini](CodeSystem-regimen-violation-cs.html), [hodisa joyini](CodeSystem-place-of-incident-cs.html), [hodisa va murojaat orasidagi vaqt oralig'ini](CodeSystem-disease-injury-delay-cs.html), oila a'zosiga qarashda [qarindoshlik darajasini](CodeSystem-relation-degree-cs.html) va [mahalliy tashrif sinflarini](CodeSystem-encounter-class-local-cs.html) qamrab oladi. Varaqa raqamlari uchun alohida [nomlash tizimi](NamingSystem-sick-leave-number-system.html) mavjud.

#### Terminologiya

Kod tizimlarining to'qqiztasi qo'shimchalar (supplement) hisoblanadi: ular yangi tushunchalar kiritmaydi, balki boshqa joyda aniqlangan kodlarga o'zbekcha va ruscha nomlarni qo'shadi. Ular SNOMED CT ni [sil kasalligidagi lokalizatsiyalar](CodeSystem-dhis-body-site-cs.html), [skriningdagi lokalizatsiyalar](CodeSystem-screening-body-site-cs.html), [diagnostik muolajalar](CodeSystem-screening-diagnostic-procedure-cs.html), [skrining kuzatuv kodlari](CodeSystem-screening-observation-codes-cs.html), [kuzatuv turlari](CodeSystem-screening-observation-type-cs.html) va ko'krak bezi topilmalari uchun; LOINC ni [laboratoriya tekshiruvlari](CodeSystem-screening-laboratory-cs.html) uchun; v3-ActCode ni [tashrif sinfi](CodeSystem-encounter-class-official-cs.html) uchun; FHIR so'rov holati kodlarini esa [parvarish rejasi holati](CodeSystem-care-plan-status-official-cs.html) uchun to'ldiradi.

SNOMED CT qo'shimchalari vaqtinchalik yechimdir. SNOMED CT ning o'zbek tiliga to'liq tarjimasi ustida ish olib borilmoqda va u tayyor bo'lgach, ushbu qo'shimchalar o'rniga o'sha tarjima qo'llaniladi.

Torroq ro'yxat bilan cheklanmagan tashxislar [to'liq XKT-10 qiymatlar to'plamiga](ValueSet-icd-10-vs.html) bog'langan. [Mahalliy kuzatuv kodi](CodeSystem-local-observation-code.html) tizimi hech bir standartda qamrab olinmagan yagona tushunchani - oldingi gospitalizatsiyalar sonini - saqlaydi.

#### Namunalar

Har bir bo'limda real namunalar mavjud: to'rtta hujjat-Bundle, shuningdek ular murojaat qiladigan bemorlar, mutaxassislar, tashkilotlar, tashriflar, kuzatuvlar, yo'llanmalar, namunalar va xulosalar. Ikkita namunaviy so'rovnoma kiritilgan: ginekologlar uchun [shikoyatlarni yig'ish shabloni](Questionnaire-screening-intake-template.html) namunaviy javobi bilan va [B va C gepatitlarini davolash so'rovnomasi](Questionnaire-hepatitis-questionnaire.html).
