## What it does

Adds the `AmbulanceEncounter` profile (on UZ Core Encounter) for an ambulance (EMS) call card. It also adds a NamingSystem for the call card number (`https://dhp.uz/fhir/core/sid/doc/uz/ambulance-call-card`), a hypertensive-crisis example with its supporting Location, Organization, Practitioner and PractitionerRole, and an Ambulance mapping page with a diagram. It adds profile intro/notes pages and changelog entries in en/ru/uz. The terminology (encounter type, reason, subject status, discharge disposition) is reused from UZ Core 0.14.0.

Note: I could not fetch the earlier review comments. The GitHub API and the PR page both returned 403 from this environment. So this is a full review of the current head, not a point-by-point check of Vadim's feedback.

Build: SUSHI ran with 0 errors and 0 warnings. The IG Publisher completed validation and page generation. Its Jekyll step was killed for lack of memory twice, so no `qa.json` was produced. I ran Jekyll separately so the pages could be screenshotted. I also ran the standalone FHIR validator on the 7 new resources:
- No profile errors.
- The only errors are three "wrong display" errors on the Uzbek displays of HL7 `v3-ActCode#EMER`, `v3-ActPriority#EM` and `v3-ParticipationType#ATND`. Those displays come from UZ Core supplements (`actcode-cs`, `encounter-priority-cs`, `participationtype-cs`), which the standalone validator does not apply. They are most likely spurious, but CI should confirm this.

## Mechanical fixes applied

- The changelogs (en/ru/uz) had a bad merge. The Ambulance Encounter entry had also been added to the already released **Version 0.14.0** section, together with a stale duplicate Blood InventoryReport line. I restored the 0.14.0 section to match `main` and kept the entry under *In development* (AGENTS.md: changelog entries go under `### In development`).

## Feedback

- **The profile does not enforce what the docs call mandatory.** The intro ("Each Ambulance Encounter Must Have", "the smallest encounter the server will accept"), the Ambulance page ("…are always sent") and the diagram (`subject` 1) all describe these as required:
  - `subject`
  - `actualPeriod`
  - `admission.dischargeDisposition` when `admission` is present

  In the profile they are still 0..1. They were 1..1 in the first commit and were later relaxed to Must Support only. Either restore the cardinalities or reword the en/ru/uz intro, the mapping page and the diagram, so implementers aren't told the server rejects something it accepts.

## Questions for the author

- Does the ambulance MIS always know the patient? An unidentified, unconscious person picked up on the street is a common ambulance case. If not, `subject` should stay optional and the docs should say how such calls are sent, rather than calling `subject` mandatory.
- Is the call card number really the only identifier an encounter can carry? `identifier 1..1` with a fixed system means no other identifier (for example, a DMED or hospital-side number) can ever be added. The guidelines (§2.8) fix the system in a slice for this reason.

Screenshots:
- `shot-1.png`: Ambulance page overview and resource diagram (the diagram shows `subject` as mandatory)
- `shot-2.png`: Ambulance call card to AmbulanceEncounter mapping table
- `shot-3.png`: profile intro "Must Have", which lists subject, actual period and discharge disposition as required although the profile does not
