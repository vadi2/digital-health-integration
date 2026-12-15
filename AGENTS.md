# DHP Integrations FHIR Implementation Guide

HL7 FHIR R5 Implementation Guide for third-party systems integrating with the Digital Health Platform, authored in FHIR Shorthand (FSH) and built with SUSHI / the HL7 IG Publisher. It depends on the [UZ Core IG](https://github.com/uzinfocom-org/digital-health-ig).

## Modelling guidelines (required reading)

Before creating or modifying any FHIR profile, extension, value set, code system, naming system, instance, or other modelling artifact, you MUST read the core IG's [`modelling-guidelines.md`](https://github.com/uzinfocom-org/digital-health-ig/blob/main/modelling-guidelines.md) in full and follow it. It defines the naming conventions, canonical URL patterns, identifier systems, cardinality rules, binding strengths, slicing patterns, terminology and versioning rules, and structural conventions every artifact must follow. It applies here too, with the canonical bases below instead of the core ones.

New clinical forms follow `docs/new-form.ru.md`. Integration mapping pages (`input/pagecontent/<integration>.md`) follow `.claude/skills/dhp-mapping-page/SKILL.md`.

## Opening a pull request

Before opening a pull request, follow `.claude/skills/create-dhp-pr/SKILL.md`: it applies the mechanical fixes from the modelling guidelines and the terminology quality checklist to what the branch changes, runs the checks and the build, and then opens the PR.

## Build Commands
- **Full build**: `scripts/_genonce.sh` (runs SUSHI itself - don't run SUSHI separately)
- **Narrative only**: `scripts/fast-narrative-rebuild.sh` re-renders `input/pagecontent/*.md` in all languages without the publisher
- **Update publisher**: `scripts/_updatePublisher.sh`
- Scripts live in `scripts/` and run from the repository root. Do not commit scripts or programs to the root folder: IG Publisher 3.0.6+ reports them as an error

## Code Style & Conventions
- **FSH files**: `input/fsh/` (profiles in `profiles/`, examples in `examples/`, terminology in `terminology/`); extra-large code systems in `input/manual-fsh/`, pre-rendered as JSON in `input/vocabulary/`
- **Content**: Markdown pages in `input/pagecontent/`, translations in `input/translations/{ru,uz}/`
- **Canonical base**: `https://dhp.uz/fhir/integrations` for profiles and `https://terminology.dhp.uz/fhir/integrations` for terminologies
- **Profile names**: profiles have descriptive names instead of the core `UZCore[Resource]` pattern and derive from the UZ Core profile where one exists. A FHIR resource name in the name, Title or `Id` is written as one word, as in modelling guidelines §2.2: `BloodServiceRequest`, `"Blood ServiceRequest"`, `blood-servicerequest` (not `blood-service-request`). Released Ids that split the resource name (the screening `*-service-request`, `screening-diagnostic-report` and `screening-document-reference` profiles, `hepatitis-questionnaire-response` and the `*-episode-of-care` profiles) stay as they are
- **Identifier systems**: reuse the core `https://dhp.uz/fhir/core/sid/{namespace}/{country}/{type}` systems (modelling guidelines §2.8)
- **Changelog**: add entries under `### In development` in all three changelogs (`input/pagecontent/changelog.md` and `input/translations/{ru,uz}/pagecontent/changelog.md`). Within each `####` category, keep entries in alphabetical order by their visible text (ignore link brackets; Latin before Cyrillic), each language sorted on its own. Insert a new entry at its sorted place rather than at the end: entries that concurrent PRs add at the same spot conflict on GitHub. The changelog describes changes since the last release: when an artifact was added under *In development*, later changes to it update its *Added* entry rather than getting a *Changed*, *Removed* or *Breaking changes* entry of their own.
- **Questionnaires**: a questionnaire that belongs to an integration names it in a `program` useContext coded from `integration-area-cs`, so the [questionnaires](input/pagecontent/forms.md) page can group it
