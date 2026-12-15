ValueSet: Form096FetalPresentationVS
Id: fetal-presentation-vs
Title: "Form 096 fetal presentation"
Description: "Fetal presentation codes for Form 096 observations and newborn presentation at birth. Transverse lie is represented separately using fetal-lie-vs."
* insert IntegrationsValueSet(fetal-presentation-vs)
* ^status = #draft
* ^experimental = true

* $sct#1209182005 "Cephalic fetal presentation"
* $sct#70028003 "Vertex presentation"
* $sct#21882006 "Face presentation of fetus"
* $sct#8014007 "Brow presentation"
* $sct#6096002 "Breech presentation"
* $sct#49168004 "Complete breech presentation"
* $sct#38049006 "Incomplete breech presentation"
* $sct#249098007 "Knee presentation"
* $sct#249097002 "Footling breech presentation"
* $sct#871479001 "Uncertain presentation of fetus"

// Supplements providing Russian and Uzbek displays.
* ^extension[+].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(Form096SnomedSupplementCS)
* ^extension[+].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(Form111SnomedSupplementCS)
