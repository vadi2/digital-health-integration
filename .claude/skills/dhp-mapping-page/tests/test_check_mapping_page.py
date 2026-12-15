#!/usr/bin/env python3
"""Fixture tests for check-mapping-page.py. Run: python3 test_check_mapping_page.py [script]"""
import os
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
SCRIPT = os.path.abspath(sys.argv[1]) if len(sys.argv) > 1 else os.path.join(HERE, os.pardir, "scripts", "check-mapping-page.py")

SUSHI = "dependencies:\n  hl7.terminology.r5: 7.5.0\n  uz.dhp.core: 0.14.0\n"
GOOD = {
    "en": "### Overview {#overview}\n\n<div>{% include p-model-en.svg %}</div>\n\n{body}\n",
    "ru": "### Обзор {#overview}\n\n<div>{% include p-model-ru.svg %}</div>\n\n{body}\n",
    "uz": "### Umumiy {#overview}\n\n<div>{% include p-model-uz.svg %}</div>\n\n{body}\n",
}
LANG_DIR = {"en": "input/pagecontent", "ru": "input/translations/ru/pagecontent", "uz": "input/translations/uz/pagecontent"}


def run(body="", pages=None, sushi=SUSHI, cache=True, files=(), arg="p", bad_json=False):
    root = tempfile.mkdtemp()
    try:
        sdir = os.path.join(root, ".claude", "skills", "dhp-mapping-page", "scripts")
        os.makedirs(sdir)
        shutil.copy(SCRIPT, os.path.join(sdir, "check-mapping-page.py"))
        open(os.path.join(root, "sushi-config.yaml"), "w").write(sushi)
        pages = pages or {k: v.replace("{body}", body) for k, v in GOOD.items()}
        for lang, text in pages.items():
            d = os.path.join(root, LANG_DIR[lang])
            os.makedirs(d, exist_ok=True)
            open(os.path.join(d, "p.md"), "w").write(text)
        img = os.path.join(root, "input", "images-source")
        os.makedirs(img)
        for lang in LANG_DIR:
            open(os.path.join(img, f"p-model-{lang}.plantuml"), "w").close()
        res = os.path.join(root, "fsh-generated", "resources")
        os.makedirs(res)
        open(os.path.join(res, "ValueSet-local-vs.json"), "w").close()
        for f in files:
            path = os.path.join(root, f)
            os.makedirs(os.path.dirname(path), exist_ok=True)
            if bad_json:
                content = "{not json"
            elif f.endswith(".json"):
                content = '{"resourceType": "ValueSet", "id": "ex-local"}'
            else:
                content = ""
            open(path, "w").write(content)
        cache_dir = os.path.join(root, "cache")
        pkg = os.path.join(cache_dir, "uz.dhp.core#0.14.0", "package")
        if cache:
            os.makedirs(os.path.join(pkg, "examples"))
            open(os.path.join(pkg, "ValueSet-real-vs.json"), "w").close()
            open(os.path.join(pkg, "StructureDefinition-uz-core-patient.json"), "w").close()
            open(os.path.join(pkg, "examples", "Patient-example-salim.json"), "w").close()
        env = dict(os.environ, FHIR_PACKAGE_CACHE=cache_dir)
        p = subprocess.run([sys.executable, os.path.join(sdir, "check-mapping-page.py"), arg],
                           capture_output=True, text=True, env=env, cwd=root)
        return p.returncode, p.stdout + p.stderr
    finally:
        shutil.rmtree(root)


def errors(out):
    return [l for l in out.splitlines() if l.startswith("ERROR")]


CASES = []


def case(fn):
    CASES.append(fn)
    return fn


@case
def clean_page_passes():
    rc, out = run("[a](https://dhp.uz/fhir/core/ValueSet-real-vs.html) [b](ValueSet-local-vs.html)")
    return rc == 0 and not errors(out), out


@case
def language_core_link_checked():
    rc, out = run("[a](https://dhp.uz/fhir/core/en/ValueSet-nonexistent-vs.html)")
    return rc != 0 and "nonexistent" in out, out


@case
def old_version_core_link_flagged():
    rc, out = run("[a](https://dhp.uz/fhir/core/0.13.0/ValueSet-real-vs.html)")
    return rc != 0 and "0.13.0" in out, out


@case
def core_page_suffixes_and_examples_resolve():
    rc, out = run("[a](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-patient-definitions.html) "
                  "[b](https://dhp.uz/fhir/core/StructureDefinition-uz-core-patient.json.html) "
                  "[c](https://dhp.uz/fhir/core/en/Patient-example-salim.html) "
                  "[d](https://dhp.uz/fhir/core/en/workflow-lab.html) [e](https://dhp.uz/fhir/core/api-access.html#security)")
    return rc == 0 and not errors(out), out


@case
def local_link_forms_checked():
    found = []
    for body in ('<a href="ValueSet-missing1-vs.html">x</a>', "[e]: ValueSet-missing2-vs.html", "[f](./ValueSet-missing3-vs.html)"):
        rc, out = run(body)
        found.append(rc != 0 and "missing" in out)
    return all(found), str(found)


@case
def local_resource_variants_resolve():
    rc, out = run("[a](ValueSet-local-vs.json.html) [b](ValueSet-local-vs.html#x) [c](ValueSet-ex-local.html) [d](index.html)",
                  files=["input/examples/example-thing.json"])
    return rc == 0 and not errors(out), out


@case
def missing_cache_fails():
    rc, out = run("[a](https://dhp.uz/fhir/core/ValueSet-real-vs.html)", cache=False)
    return rc != 0, out


@case
def missing_core_dependency_reports_cleanly():
    rc, out = run(sushi="dependencies:\n  hl7.terminology.r5: 7.5.0\n")
    return rc != 0 and "Traceback" not in out and "uz.dhp.core" in out, out


@case
def quoted_and_object_versions_parse():
    ok = []
    for sushi in ('dependencies:\n  uz.dhp.core: "0.14.0"\n',
                  "dependencies:\n  uz.dhp.core:\n    id: uzcore\n    uri: https://dhp.uz/fhir/core/ImplementationGuide/uz.dhp.core\n    version: 0.14.0\n"):
        rc, out = run("UZ Core 0.14.0 [a](https://dhp.uz/fhir/core/ValueSet-nonexistent-vs.html)", sushi=sushi)
        ok.append("nonexistent" in out and "mentions UZ Core 0.14.0" not in out)
    return all(ok), str(ok)


@case
def unanchored_headings_flagged():
    found = []
    for h in ("### Uses {{ site.data.fhir.ver }} values", "##### Deep heading", "### Foo{#ab}", "### Foo {#ab} more"):
        rc, out = run(h)
        found.append(rc != 0 and "anchor" in out)
    return all(found), str(found)


@case
def valid_anchors_and_code_blocks_accepted():
    body = "### Dotted {#a.b}\n\n### Colon {#a:b}\n\n```\n## not a heading\n```\n"
    rc, out = run(body)
    return rc == 0 and not errors(out), out


@case
def page_argument_with_suffix():
    rc, out = run(arg="input/pagecontent/p.md")
    return rc == 0 and not errors(out), out


@case
def fences_closed_by_longer_or_nested_markers():
    body = ("````\n```\n## inner\n```\n````\n\n"
            "```\ncode\n````\n\n### After fence\n\n[x](ValueSet-nope.html)\n")
    rc, out = run(body)
    errs = errors(out)
    return ("inner" not in out and any("After fence" in e for e in errs)
            and any("ValueSet-nope" in e for e in errs)), out


@case
def commented_headings_ignored():
    rc, out = run("<!--\n## hidden\n-->\n\n{% comment %}\n## hidden too\n{% endcomment %}\n")
    return rc == 0 and not errors(out), out


@case
def anchor_must_start_with_letter():
    rc, out = run("### Bar {#1foo}")
    return rc != 0 and "anchor" in out, out


@case
def definitions_suffix_only_for_structuredefinitions():
    rc, out = run("[a](ValueSet-local-vs-definitions.html)")
    return rc != 0 and "ValueSet-local-vs-definitions" in out, out


@case
def example_file_name_is_not_a_page():
    rc, out = run("[a](ValueSet-wrongname.html)", files=["input/examples/ValueSet-wrongname.json"])
    return rc != 0 and "ValueSet-wrongname" in out, out


@case
def unreadable_example_json_reported():
    rc, out = run("", files=["input/examples/broken.json"], bad_json=True)
    return "broken.json" in out, out


@case
def absolute_own_ig_links_checked():
    rc, out = run("[y](https://dhp.uz/fhir/integrations/ValueSet-nope2.html) "
                  "[z](https://dhp.uz/fhir/integrations/en/ValueSet-nope3.html)")
    return rc != 0 and "nope2" in out and "nope3" in out, out


@case
def url_in_link_text_does_not_hide_link():
    rc, out = run("[`https://dhp.uz/fhir/core/ValueSet/gone-vs`](https://dhp.uz/fhir/core/ValueSet-gone-vs.html)")
    return rc != 0 and "ValueSet-gone-vs" in out, out


@case
def object_version_with_blank_and_comment_lines():
    ok = []
    for sushi in ("dependencies:\n  uz.dhp.core:\n    id: uzcore\n\n  # note\n    version: 0.14.0\n",
                  "dependencies:\n  uz.dhp.core: { id: uzcore, version: 0.14.0 }\n"):
        rc, out = run("UZ Core 0.14.0", sushi=sushi)
        ok.append(rc == 0)
    return all(ok), str(ok)


TAIL = "\n\n### Unanchored\n\n[x](ValueSet-nope.html)\n"


def tail_checked(body):
    rc, out = run(body + TAIL)
    errs = errors(out)
    return any("Unanchored" in e for e in errs) and any("ValueSet-nope" in e for e in errs), out


@case
def unclosed_fence_does_not_hide_rest():
    return tail_checked("```\ncode")


@case
def backtick_info_string_is_not_a_fence():
    ok = [tail_checked(b)[0] for b in ("```foo` bar", "```x``` is code")]
    return all(ok), str(ok)


@case
def comments_do_not_span_structure():
    ok = [tail_checked(b)[0] for b in (
        "Text <!-- todo",
        "```xml\n<!--\n```",
    )]
    rc, out = run("```xml\n<!--\n```" + TAIL + "\nlater <!-- real -->\n")
    ok.append(any("Unanchored" in e for e in errors(out)))
    return all(ok), str(ok)


if __name__ == "__main__":
    failed = 0
    for fn in CASES:
        ok, detail = fn()
        print(("PASS " if ok else "FAIL ") + fn.__name__)
        if not ok:
            failed += 1
            print("   ", detail.strip().replace("\n", "\n    ")[:600])
    print(f"{len(CASES) - failed}/{len(CASES)} passed")
    sys.exit(1 if failed else 0)
