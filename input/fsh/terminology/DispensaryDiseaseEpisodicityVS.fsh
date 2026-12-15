ValueSet: DispensaryDiseaseEpisodicityVS
Id: dispensary-disease-episodicity-vs
Title: "Dispensary disease episodicity"
Description: "Whether a disease for which a patient is placed under dispensary observation was detected for the first time in the patient's life or in the current year. SNOMED CT has no concept for the current year, so that one keeps its local code."
* insert IntegrationsValueSet(dispensary-disease-episodicity-vs)
* ^experimental = true

* include $sct#255217005 "First episode"
* include dispensary-disease-nature-cs#chr-0128-0005
