ValueSet: BloodGroupRhVS
Id: blood-group-rh-vs
Title: "Blood group and Rh factor"
Description: "Blood groups and Rh factors"
* insert IntegrationsValueSet(blood-group-rh-vs)
* ^status = #draft
* ^experimental = true
* ^extension[+].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(BloodGroupRhSnomedCS)
* include $sct#278147001
* include $sct#278148006
* include $sct#278149003
* include $sct#278152006
* include $sct#278150003
* include $sct#278153001
* include $sct#278151004
* include $sct#278154007
