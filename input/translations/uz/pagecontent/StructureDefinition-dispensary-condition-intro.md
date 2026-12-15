> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Dispensary Condition - bemor dispanser hisobiga olingan tashxis. Bu dispanser kuzatuvidagi [EpisodeOfCare](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-episodeofcare.html) `diagnosis.condition` da `final` tashxis roli bilan havola qiladigan [UZ Core Condition](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-condition.html). DMED `disease_nature` da yuboradigan kasallik xususiyati ikki kengaytmadan biriga tushadi: o'tkir va yarim o'tkir kasallikning kechishi bo'lib, HL7 [condition-diseaseCourse](https://hl7.org/fhir/extensions/StructureDefinition-condition-diseaseCourse.html) kengaytmasida yuboriladi, hayotda yoki joriy yilda birinchi marta aniqlangani esa [Dispensary Disease Episodicity](StructureDefinition-dispensary-disease-episodicity.html) kengaytmasiga tushadi. Ikkalasi ham SNOMED CT da tushuncha mavjud bo'lsa undan foydalanadi va faqat "joriy yilda birinchi marta" mahalliy `chr-0128-0005` kodini saqlaydi. `disease_nature` `unspecified` bo'lsa, hech bir kengaytma yuborilmaydi. [DMED - DHP ConceptMap](ConceptMap-dmed-dispensary-disease-nature-to-dhp.html) har bir DMED qiymati uchun kodni beradi.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](https://dhp.uz/fhir/core/uz/must-support.html)) - hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir Dispensary Condition quyidagilarga ega bo'lishi shart

Har bir holat klinik holatga (`clinicalStatus`) va bemorga (`subject`) ega bo'lishi shart.

#### Har bir Dispensary Condition quyidagilarni qo'llab-quvvatlashi shart

- kasallikning kechishi (`condition-diseaseCourse`: o'tkir / yarim o'tkir);
- kasallik bemorning hayotida yoki joriy yilda birinchi marta aniqlanganmi (`dispensary-disease-episodicity`);
- tashxisning klinik holati (active / recurrence / relapse / inactive / remission / resolved) va tasdiqlanish holati;
- tashxis (`code`, XKT-10 kodi), uning og'irligi, joylashuvi va tashxis turi;
- bemor (`subject`) va tashxis qo'yilgan murojaat (`encounter`);
- kasallik qachon boshlangani va tugagani (`onset[x]`, `abatement[x]`) hamda qachon qayd etilgani (`recordedDate`);
- tashxisni qayd etishda kim ishtirok etgani (`participant`) va izohlar (`note`).

### JSON ni bosqichma-bosqich qurish

Quyidagi misollar eng kichik yaroqli holatdan har bir kengaytmali holatgacha boradi. Ularning har biri ushbu profil bo'yicha validatsiyadan o'tadi. To'liq namunaviy nusxalar - [o'tkir miokard infarkti](Condition-example-dispensary-condition.html), [shu yil birinchi marta aniqlangan gipertenziya](Condition-example-dispensary-condition-first-this-year.html) va ulardan birinchisiga havola qiladigan [dispanser kuzatuvi EpisodeOfCare](EpisodeOfCare-example-dispensary-episode-of-care.html).

#### Eng kichik Dispensary Condition

Asosiy resurs `clinicalStatus` va `subject` ni talab qiladi, va har bir resurs o'z profilini `meta.profile` da ko'rsatadi. DMED `disease_nature` = `unspecified` bilan yuborgan holat shunday ko'rinadi:

```json
{
  "resourceType": "Condition",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/dispensary-condition"] },
  "clinicalStatus": { "coding": [ {
    "system": "http://terminology.hl7.org/CodeSystem/condition-clinical",
    "code": "active"
  } ] },
  "code": { "coding": [ { "system": "http://hl7.org/fhir/sid/icd-10", "code": "I21.9" } ] },
  "subject": { "reference": "Patient/[id]" },
  "recordedDate": "2026-06-17"
}
```

#### O'tkir yoki yarim o'tkir kasallik

O'tkir va yarim o'tkir kasallikning kechishi, shuning uchun ular HL7 `condition-diseaseCourse` kengaytmasida SNOMED CT kodi bilan yuboriladi: o'tkir uchun `424124008`, yarim o'tkir uchun `19939008`.

```json
{
  "resourceType": "Condition",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/dispensary-condition"] },
  "extension": [ {
    "url": "http://hl7.org/fhir/StructureDefinition/condition-diseaseCourse",
    "valueCodeableConcept": { "coding": [ { "system": "http://snomed.info/sct", "code": "424124008" } ] }
  } ],
  "clinicalStatus": { "coding": [ {
    "system": "http://terminology.hl7.org/CodeSystem/condition-clinical",
    "code": "active"
  } ] },
  "code": { "coding": [ { "system": "http://hl7.org/fhir/sid/icd-10", "code": "I21.9" } ] },
  "subject": { "reference": "Patient/[id]" },
  "recordedDate": "2026-06-17"
}
```

#### Birinchi marta aniqlangan kasallik

Bemorning hayotida birinchi marta aniqlangan kasallik Dispensary Disease Episodicity kengaytmasida SNOMED CT `255217005` kodi bilan yuboriladi. SNOMED CT da joriy yil uchun tushuncha yo'q, shuning uchun shu yil birinchi marta aniqlangan kasallik mahalliy `chr-0128-0005` kodini saqlaydi:

```json
{
  "resourceType": "Condition",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/dispensary-condition"] },
  "extension": [ {
    "url": "https://dhp.uz/fhir/integrations/StructureDefinition/dispensary-disease-episodicity",
    "valueCodeableConcept": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/dispensary-disease-nature-cs",
      "code": "chr-0128-0005"
    } ] }
  } ],
  "clinicalStatus": { "coding": [ {
    "system": "http://terminology.hl7.org/CodeSystem/condition-clinical",
    "code": "active"
  } ] },
  "code": { "coding": [ { "system": "http://hl7.org/fhir/sid/icd-10", "code": "I10" } ] },
  "subject": { "reference": "Patient/[id]" },
  "recordedDate": "2026-09-02"
}
```

API chaqiruvlari misollari uchun ushbu sahifaning pastidagi [Tez boshlash](#quick-start) bo'limiga qarang.
