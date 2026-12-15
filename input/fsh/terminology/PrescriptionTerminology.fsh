CodeSystem: PrescriptionErrorCS
Id: prescription-error-cs
Title: "Prescription integration error"
Description: "Stable prescription-specific error codes used in OperationOutcome.issue.details.coding."
* insert OriginalCodeSystemDraft(prescription-error-cs)
* ^publisher = "Uzinfocom"
* #terminology-crosswalk-not-found "Ma'lumotnomada kod moslashuvi topilmadi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Не найдено соответствие кода в справочнике"
  * ^designation[+].language = #en
  * ^designation[=].value = "Terminology crosswalk not found"
* #reimbursement-eligibility-failed "Bemorda reimbursatsiya huquqi yo'q"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Пациент не имеет права на реимбурсацию"
  * ^designation[+].language = #en
  * ^designation[=].value = "Reimbursement eligibility failed"
* #reimbursement-inn-limit-exceeded "XPN bo'yicha reimbursatsiya limiti oshib ketdi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Превышен лимит реимбурсации по МНН"
  * ^designation[+].language = #en
  * ^designation[=].value = "Reimbursement INN limit exceeded"
* #reimbursement-repeat-too-soon "So'nggi 30 kun ichida ushbu XPN bilan reimbursatsiya retsepti mavjud"
  * ^designation[0].language = #ru
  * ^designation[=].value = "За последние 30 дней уже есть реимбурсационный рецепт с этим МНН"
  * ^designation[+].language = #en
  * ^designation[=].value = "Another reimbursement prescription for this INN exists in the previous 30 days"
* #reimbursement-partial-dispense-forbidden "Reimbursatsiya retsepti bo'yicha qisman berish taqiqlangan"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Частичный отпуск по реимбурсационному рецепту запрещён"
  * ^designation[+].language = #en
  * ^designation[=].value = "Partial reimbursement dispense is forbidden"
* #duration-exceeded "Retsept muddati 90 kundan oshadi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Длительность рецепта превышает 90 дней"
  * ^designation[+].language = #en
  * ^designation[=].value = "Prescription duration exceeds 90 days"
* #review-required "Tekshiruvchining tasdig'i talab qilinadi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Требуется подтверждение проверяющего"
  * ^designation[+].language = #en
  * ^designation[=].value = "Reviewer approval is required"
* #quantity-exceeds-prescribed "Beriladigan miqdor buyurilgan miqdordan oshadi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Выдаваемое количество превышает назначенное"
  * ^designation[+].language = #en
  * ^designation[=].value = "Dispensed quantity exceeds the prescribed quantity"
* #version-conflict "Resurs versiyalari ziddiyati"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Конфликт версий ресурса"
  * ^designation[+].language = #en
  * ^designation[=].value = "Resource version conflict"

ValueSet: PrescriptionErrorVS
Id: prescription-error-vs
Title: "Prescription integration error"
Description: "Allowed prescription-specific error codes."
* insert IntegrationsValueSet(prescription-error-vs)
* ^status = #draft
* ^experimental = true
* include codes from system PrescriptionErrorCS

CodeSystem: DMEDPrescriptionTypeCS
Id: dmed-prescription-type-cs
Title: "DMED prescription type"
Description: "DMED prescription types."
* insert OriginalCodeSystemDraft(dmed-prescription-type-cs)
* ^language = #en
* #simple "Ordinary"
* #reimbursement "Reimbursement"

ValueSet: DMEDPrescriptionTypeVS
Id: dmed-prescription-type-vs
Title: "DMED prescription type"
Description: "Source prescription types used by DMED."
* insert IntegrationsValueSet(dmed-prescription-type-vs)
* ^status = #draft
* ^experimental = true
* include codes from system DMEDPrescriptionTypeCS

CodeSystem: DMEDPrescriptionStatusCS
Id: dmed-prescription-status-cs
Title: "DMED prescription status"
Description: "DMED prescription statuses. DMED combines prescription, approval and dispensing states in one status."
* insert OriginalCodeSystemDraft(dmed-prescription-status-cs)
* ^language = #en
* ^publisher = "Uzinfocom"
* #approve "Approved"
  * ^designation.language = #ru
  * ^designation.value = "Подтвержден"
* #awaiting_confirmation "Awaiting confirmation"
  * ^designation.language = #ru
  * ^designation.value = "Ожидает подтверждения"
* #revision "Revision requested"
  * ^designation.language = #ru
  * ^designation.value = "На доработку"
* #created "Not issued"
  * ^designation.language = #ru
  * ^designation.value = "Не выдан"
* #partially_issued "Partially issued"
  * ^designation.language = #ru
  * ^designation.value = "Частично выдан"
* #issued "Issued"
  * ^designation.language = #ru
  * ^designation.value = "Выдан"
* #expired "Expired"
  * ^designation.language = #ru
  * ^designation.value = "Срок истек"
* #canceled "Cancelled"
  * ^designation.language = #ru
  * ^designation.value = "Отменен"
* #not_signed "Not signed"
  * ^designation.language = #ru
  * ^designation.value = "Не подписан"

ValueSet: DMEDPrescriptionStatusVS
Id: dmed-prescription-status-vs
Title: "DMED prescription status"
Description: "Source statuses used by the DMED Prescription workflow."
* insert IntegrationsValueSet(dmed-prescription-status-vs)
* ^status = #draft
* ^experimental = true
* include codes from system DMEDPrescriptionStatusCS

CodeSystem: DMEDPrescriptionRouteCS
Id: dmed-prescription-route-cs
Title: "DMED prescription route"
Description: "DMED prescription routes of administration, with the Russian names DMED shows."
* insert OriginalCodeSystemDraft(dmed-prescription-route-cs)
* ^language = #ru
* ^publisher = "Uzinfocom"
* #1 "Пероральный"
* #3 "Внутримышечный"
* #4 "Окулярный"
* #38 "Внутривенный"
* #56 "Вагинальный"
* #87 "Наружный"
* #128 "Ректальный"
* #158 "Субконъюнктивальный"
* #162 "Местный"
* #169 "В переднюю камеру глаза"
* #435 "Ингаляционный"
* #610 "Назальный"
* #789 "Внутриматочный"
* #2742 "Ушной"
* #3865 "Инъекционно"
* #3866 "Подкожный"
* #3867 "Внутриартериальный"
* #3868 "Внутрикожный"
* #3869 "Инстилляция"
* #3870 "Конъюнктивальный"
* #3871 "Энтеральный"
* #3872 "Интраназальный"
* #3873 "Внутрисуставный"
* #3874 "Внутриполостное"
* #3875 "Парентеральный"
* #3876 "Для регионарной и инфильтрационной анестезии"
* #3877 "Внутрисосудистый"
* #3878 "Интравагинально"
* #3879 "Эпидуральный"
* #3880 "Спинальная анестезия"
* #3881 "Эндотрахеально"
* #3882 "Внутрь простаты"
* #3883 "Трансдермальный"
* #3884 "Сублингвальный"
* #3885 "Инфильтрация"
* #3886 "Интравитреальный"
* #3887 "Ввдение в пазухи"
* #3888 "Через трахею"
* #3889 "Подъязычный"
* #3890 "Интрацервикальный"
* #3891 "Ретробульбарный"
* #3892 "Суборахноидальное"
* #3893 "Глазные и ушные"
* #3894 "Глазные"
* #3895 "Парабульбарное"
* #3896 "Ингаляционное"
* #3897 "Капельно"
* #3898 "Регионарная анестезия"
* #3899 "Под язычное"
* #3900 "Интратекальный"
* #3901 "Интратрахеально"
* #3902 "Внутрь"
* #3903 "Ректальное"
* #3904 "Внутриглазное"
* #3905 "Интравитральное"
* #3906 "Парентеральное введение"

ValueSet: DMEDPrescriptionRouteVS
Id: dmed-prescription-route-vs
Title: "DMED prescription route"
Description: "All DMED prescription routes of administration."
* insert IntegrationsValueSet(dmed-prescription-route-vs)
* ^status = #draft
* ^experimental = true
* include codes from system DMEDPrescriptionRouteCS

CodeSystem: DMEDAdministrationMethodCS
Id: dmed-administration-method-cs
Title: "DMED administration method"
Description: "Administration methods of a DMED treatment course item, with the Russian names DMED shows. DMED shows the name of parenteral with a typo, corrected here."
* insert OriginalCodeSystemDraft(dmed-administration-method-cs)
* ^language = #ru
* ^publisher = "Uzinfocom"
* #caudal "Каудально"
* #combined "Комбинированно"
* #endoneural "Эндоневрально"
* #endotracheal "Эндотрахеально (интубационно)"
* #epidural "Эпидурально/перидурально"
* #infiltration "Инфильтрационно"
* #inhalation "Ингаляционно"
* #intradermal "Внутрикожно"
* #intramuscular "Внутримышечно"
* #intravascular "Внутрисосудисто"
* #intravenous "Внутривенно"
* #oral "Перорально"
* #paracervical "Парацервикально"
* #parenteral "Парентерально"
* #perineural "Периневрально"
* #rectal "Ректально"
* #subarachnoid "Субарахноидально"
* #subcutaneous "Подкожно"
* #sublingual "Сублингвально"
* #topical "Аппликационно/поверхностно"
* #transmucosal "Трансбуккально"

ValueSet: DMEDAdministrationMethodVS
Id: dmed-administration-method-vs
Title: "DMED administration method"
Description: "All administration methods of a DMED treatment course item."
* insert IntegrationsValueSet(dmed-administration-method-vs)
* ^status = #draft
* ^experimental = true
* include codes from system DMEDAdministrationMethodCS
