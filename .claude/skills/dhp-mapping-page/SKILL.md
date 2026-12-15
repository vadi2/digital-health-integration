---
name: dhp-mapping-page
description: Write, rewrite or audit an integration mapping page in the DHP Integrations FHIR IG (input/pagecontent/<integration>.md and its ru/uz translations) - the page that shows how an integration's data maps to FHIR resources, with a resource diagram and one mapping table per resource. Covers the house layout, the PlantUML model diagram, and a correctness audit of every row against the profiles, UZ Core and the examples. Use when asked to write, fix, align, review or check a mapping page, or when an integration's profiles or examples change and its page has to follow.
---

# Writing and auditing an integration mapping page

A mapping page is the first thing an integrator reads, so every row must be true
of the profiles and examples it links. A clean QA report does not mean that: the
publisher does not check that a linked value set is the one actually bound, that
a "required" claim matches the cardinality, or that an example is realistic.

Work through the stages in order. When auditing an existing page, skip to stage 3.

## Stage 1 - Read the sources

Read, in full:
- `input/pagecontent/orders.md` as the reference layout, and one more page in
  the same layout (`sick-leave.md` or `hepatitis.md`);
- every profile, extension and terminology file of the integration in `input/fsh/`;
- every example the page will link, in `input/fsh/examples/`;
- the parent UZ Core profiles, from the package version in `sushi-config.yaml`
  (`~/.fhir/packages/uz.dhp.core#<version>/package`), not from memory or a dev build.

## Stage 2 - Lay out the page

Follow `orders.md`:

1. The `<style>` block for even full-width tables, then one sentence on what the
   page documents.
2. `### Overview {#overview}`: the integration's purpose and legal basis, which
   standard code systems are used directly and which concepts need local codes,
   one paragraph linking the sections, then the diagram:
   `<div>{% include <name>-model-<lang>.svg %}</div><br clear="all"/>`.
3. One `###` section per resource, titled by what the user does, with the
   resource type in brackets: `### Making a referral (ServiceRequest) {#making-a-referral}`.
   Each has one or two sentences of purpose, `Profile:` and `Example:` lines,
   then a table:

   | Information to record | Value set | Example code | Stored in |
   | :--- | :--- | :--- | :--- |

   Use one row per element the integration sends. Value set is a link, or `-` for
   uncoded elements. Example code is taken from the linked example and written as
   `system#code` (display), with `SNOMED CT#`, `LOINC#` and `ICD-10#` for standard
   systems. Stored in is the FHIR path, with slice names. Put modelling notes
   (why a slice, why a local code, what is not enforced) in short paragraphs
   after the table, not in the cells.
4. A workflow with steps (Task chains, lifecycle statuses) gets a `####` table
   that follows one example through every step.
5. `### Supporting resources {#supporting-resources}`, with the columns
   Resource | Referenced as | Example | Role. Role names the elements that
   reference the resource.

Every heading carries an explicit `{#id}` anchor, identical in all three languages,
so in-page links work in the translations.

### The diagram

Write `input/images-source/<name>-model-{en,ru,uz}.plantuml`, modelled on
`orders-model-en.plantuml`: `hide circle`, `hide empty members`, a title, one
class per resource linked to its profile page (`{Open the X profile}` tooltip),
this IG's profiles highlighted `#E8F0FE`, arrows labelled with the referencing
element and cardinalities on both ends. Show the clinical graph only and say in
the `caption` that organizations, practitioners and other actors are left out.
Point arrows at Patient (`Patient "1" <-- "0..*" X`) so it sits on top and the
labels do not crowd. After the build, open the rendered SVG and check that no
labels overlap.

## Stage 3 - Audit every row

Check each claim against its source, not against the page's previous wording:

- Value set: open the profile's snapshot (or its UZ Core parent) and link the
  value set that is actually bound. UZ Core binds its own value sets for many
  elements where base FHIR has one (`status`, `intent`, `priority`, Composition
  `status`), so a `hl7.org/fhir/R5/valueset-*` link is usually wrong. When a
  binding is only `example` or `preferred`, say so in a note if the page lists
  the value set as if it were enforced.
- Example code: the code and display must be the ones in the linked example,
  and the display must be the code system's own designation in that language,
  not shortened.
- Cardinality: "required" means `1..`; an identifier whose `system` and
  `value` are mandatory only inside an optional element is "required when present".
- Terminology claims: a sentence about when local codes are used or what a
  ConceptMap does must match the CodeSystem and the ConceptMap's actual
  relationships (equivalent, broader, narrower, related-to).
- Reference semantics: describe what a reference means in every example, not
  just the first one (for example `partOf` points to the step that handed the
  referral on, which is not always the previous step).
- Example realism: roles carry the code of the job they do, each clinician
  is a separate Practitioner, a role is attached only to services of its own
  organization, and each workflow step is owned by the organization that performs
  it. Fix the examples rather than describe unrealistic ones.
- Links: every local link points to a resource the build produces, and every
  UZ Core link exists in the package version the IG depends on.
- Profile intro and notes pages of the integration
  (`StructureDefinition-<id>-intro.md`/`-notes.md`, in all languages) must not
  contradict the page or name a stale UZ Core version.

Fixes that leave one right answer are made directly. Leave modelling questions
(an overlapping profile, a doubtful code choice, a binding strength) unchanged and
report them to the user.

## Stage 4 - Translations

Write `input/translations/ru/pagecontent/<name>.md` and the `uz` one with the same
structure, anchors and links, and a machine-translation disclaimer blockquote at
the top as the other translated pages have. Headers:

| en | ru | uz |
| :--- | :--- | :--- |
| Information to record / Value set / Example code / Stored in | Записываемая информация / Справочник / Пример кода / Где хранится | Qayd etiladigan ma'lumot / Ma'lumotnoma / Misol kodi / Qayerda saqlanadi |
| Profile: / Example: | Профиль: / Пример: | Profil: / Misol: |
| Overview | Обзор | Umumiy ma'lumot |
| Supporting resources | Вспомогательные ресурсы | Yordamchi resurslar |
| Resource / Referenced as / Example / Role | Ресурс / Как указывается / Пример / Роль | Resurs / Qanday havola qilinadi / Misol / Rol |

Example code displays use the ru or uz designation of the code. Use plain `"..."`
quotes rather than guillemets, and a spaced hyphen rather than an em dash.

## Stage 5 - Check

```bash
python3 .claude/skills/dhp-mapping-page/scripts/check-mapping-page.py <name>
```

It needs a prior build (for `fsh-generated/` and the cached UZ Core package). It
reports headings without an explicit anchor and ru/uz anchors that differ from en,
a missing diagram include or PlantUML source, UZ Core resource links that the
dependency's package does not have or that pin another version, local resource
links that the IG does not build, and stale "UZ Core X.Y.Z" mentions. It warns on
base FHIR value set links (check them by hand), em dashes and guillemets. Fix
every error. If you change the script, run
`python3 .claude/skills/dhp-mapping-page/tests/test_check_mapping_page.py`.

Then build: `scripts/fast-narrative-rebuild.sh` if only Markdown changed,
`scripts/_genonce.sh` if FSH or a diagram changed. In `output/qa.html`, the
integration's resources and pages must have no errors or warnings (`qa.txt`
counts include suppressed messages). Open the page in all three languages and
check that the tables, diagram and links render.

Add an entry under `### In development` in the three changelogs (see
`AGENTS.md`), mentioning example fixes too.

Finish by telling the user what the audit found and fixed, and the modelling
questions left for them.
