ValueSet: Form096MaternalLaboratoryAndBloodCodeVS
Id: maternal-laboratory-and-blood-code-vs
Title: "Form 096 admission laboratory test"
Description: "Observation codes for admission laboratory tests in Form 096. Tests shared with Form 111 use the same codes. Results go in Observation.value[x] as a code from blood-group-vs, blood-rh-vs or positive-negative-result-vs, or as valueString for free text."
* insert IntegrationsValueSet(maternal-laboratory-and-blood-code-vs)
* ^status = #draft
* ^experimental = true

* $loinc#883-9 "ABO group [Type] in Blood"
* $loinc#10331-7 "Rh [Type] in Blood"
* $loinc#718-7 "Hemoglobin [Mass/volume] in Blood"
* $loinc#890-4 "Blood group antibody screen [Presence] in Serum or Plasma"
* $loinc#58410-2 "CBC panel - Blood by Automated count"
* $loinc#22461-8 "Reagin Ab [Presence] in Serum"
* $loinc#5195-3 "Hepatitis B virus surface Ag [Presence] in Serum"
* $loinc#22577-1 "Toxoplasma gondii Ab [Presence] in Serum"
* $loinc#24356-8 "Urinalysis complete panel - Urine"
* $loinc#14361-0 "Microscopic observation [Identifier] in Vaginal fluid by Gram stain"
* $loinc#10704-5 "Ova and parasites identified in Stool by Light microscopy"
* $loinc#7918-6 "HIV 1+2 Ab [Presence] in Serum"
* $loinc#7917-8 "HIV 1 Ab [Presence] in Serum"
* $loinc#30361-0 "HIV 2 Ab [Presence] in Serum or Plasma by Immunoassay"
* $loinc#80387-4 "HIV 1+2 Ab [Presence] in Serum, Plasma or Blood by Rapid immunoassay"
* $form111-analysis-test-code-cs#chr-0001-00001 "Gonokokk"
* $form111-analysis-test-code-cs#chr-0001-00006 "Boshqa tahlil"

// Supplements providing Russian and Uzbek displays.
* ^extension[+].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(Form096LoincSupplementCS)
* ^extension[+].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(Form111LoincSupplementCS)
