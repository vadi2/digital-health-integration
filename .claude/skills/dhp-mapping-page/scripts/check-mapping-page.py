#!/usr/bin/env python3
"""Mechanical checks for an integration mapping page and its ru/uz translations.

Usage: check-mapping-page.py <page>   e.g. check-mapping-page.py orders
"""
import glob
import json
import os
import re
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), *[os.pardir] * 4))
LANGS = {
    "en": "input/pagecontent",
    "ru": "input/translations/ru/pagecontent",
    "uz": "input/translations/uz/pagecontent",
}
FENCE_OPEN = re.compile(r"^ {0,3}(?:(`{3,})(?!.*`)|(~{3,}))")
LIQUID_COMMENT = re.compile(r"\{%-?\s*comment\s*-?%\}.*?\{%-?\s*endcomment\s*-?%\}", re.S)
HTML_COMMENT = re.compile(r"^ {0,3}<!--.*?-->|<!--(?:(?!\n[ \t]*\n).)*?-->", re.S | re.M)
HEADING = re.compile(r"^#{2,6}[ \t].*$", re.M)
ANCHOR = re.compile(r"[ \t]\{#([A-Za-z_:][\w:.-]*)\}[ \t]*$")
CORE_LINK = re.compile(
    r"https://dhp\.uz/fhir/core/(?:(\d+\.\d+\.\d+)/)?(?:(?:en|ru|uz)/)?([^\s)\"'#>|\]\[(`<]+?)\.html"
)
LOCAL_LINK = re.compile(
    r"(?:\]\(|href=\"|^\[[^\]]+\]:[ \t]*)"
    r"(?:\./|https?://dhp\.uz/fhir/integrations/(?:\d+\.\d+\.\d+/)?(?:(?:en|ru|uz)/)?)?([A-Z][A-Za-z]+-[^\s)\"'#>|/]+?)\.html", re.M
)
FORMAT_SUFFIX = re.compile(r"\.(json|xml|ttl)$")
PROFILE_SUFFIX = re.compile(r"^(StructureDefinition-.+?)-(definitions|mappings|examples|testing)$")
RESOURCE_PAGE = re.compile(r"^[A-Z][A-Za-z]+-")


def core_version():
    cfg = open(os.path.join(ROOT, "sushi-config.yaml"), encoding="utf-8").read()
    m = re.search(r"^([ \t]*)uz\.dhp\.core:[ \t]*(.*)$", cfg, re.M)
    if not m:
        return None
    value = m.group(2).split("#")[0].strip()
    if value.startswith("{"):
        v = re.search(r"version:[ \t]*[\"']?([^\"',}\s]+)", value)
        return v.group(1) if v else None
    if value:
        return value.strip("\"'")
    block = re.match(r"((?:\n(?:" + m.group(1) + r"[ \t]+.*|[ \t]*(?:#.*)?))*)", cfg[m.end():])
    v = re.search(r"^[ \t]+version:[ \t]*[\"']?([^\"'\s#]+)", block.group(1), re.M)
    return v.group(1) if v else None


def resource_name(name):
    name = FORMAT_SUFFIX.sub("", name)
    m = PROFILE_SUFFIX.match(name)
    return m.group(1) if m else name


def prose_only(text):
    out, fence, held = [], None, []
    for line in LIQUID_COMMENT.sub("", text).split("\n"):
        if fence:
            held.append(line)
            if re.match(r"^ {0,3}" + re.escape(fence[0]) + "{" + str(len(fence)) + r",}[ \t]*$", line):
                fence, held = None, []
            continue
        m = FENCE_OPEN.match(line)
        if m:
            fence, held = m.group(1) or m.group(2), [line]
            continue
        out.append(line)
    out.extend(held)
    return HTML_COMMENT.sub("", "\n".join(out))


def local_resources(warnings):
    names = set()
    gen = os.path.join(ROOT, "fsh-generated", "resources")
    if not os.path.isdir(gen):
        return None
    for f in glob.glob(os.path.join(gen, "*.json")):
        names.add(os.path.basename(f)[:-5])
    for folder in ("input/vocabulary", "input/examples", "input/resources"):
        for f in glob.glob(os.path.join(ROOT, folder, "*.json")):
            try:
                res = json.load(open(f, encoding="utf-8"))
                names.add(f"{res['resourceType']}-{res['id']}")
            except (ValueError, KeyError, TypeError) as e:
                warnings.append(f"cannot read resourceType and id from {os.path.relpath(f, ROOT)}: {e!r}")
    return names


def main(page):
    page = os.path.splitext(os.path.basename(page))[0]
    errors, warnings = [], []
    version = core_version()
    if not version:
        print("ERROR sushi-config.yaml has no uz.dhp.core dependency version")
        return 2
    cache = os.environ.get("FHIR_PACKAGE_CACHE", os.path.expanduser("~/.fhir/packages"))
    pkg = os.path.join(cache, f"uz.dhp.core#{version}", "package")
    if not os.path.isdir(pkg):
        errors.append(f"UZ Core package not in cache at {pkg}; run a build to fetch it, core links not checked")
        pkg = None
    local = local_resources(warnings)
    if local is None:
        errors.append("fsh-generated/resources is missing; run SUSHI or the build, local links not checked")

    anchors = {}
    for lang, folder in LANGS.items():
        path = os.path.join(ROOT, folder, f"{page}.md")
        if not os.path.exists(path):
            errors.append(f"{lang}: {os.path.relpath(path, ROOT)} is missing")
            continue
        text = open(path, encoding="utf-8").read()
        prose = prose_only(text)
        anchors[lang] = []
        for heading in HEADING.findall(prose):
            m = ANCHOR.search(heading)
            if m:
                anchors[lang].append(m.group(1))
            else:
                errors.append(f"{lang}: heading without explicit {{#id}} anchor: {heading.strip()}")
        if "\u2014" in text:
            warnings.append(f"{lang}: contains an em dash, use a spaced hyphen")
        if lang != "en" and ("«" in text or "»" in text):
            warnings.append(f"{lang}: contains guillemets, use plain quotes")
        diagrams = re.findall(r"\{% include ([\w-]+)-model-" + lang + r"\.svg %\}", prose)
        if not diagrams:
            warnings.append(f"{lang}: no <name>-model-{lang}.svg diagram include")
        for d in diagrams:
            src = os.path.join(ROOT, "input", "images-source", f"{d}-model-{lang}.plantuml")
            if not os.path.exists(src):
                errors.append(f"{lang}: diagram source {os.path.relpath(src, ROOT)} is missing")
        for pinned, name in sorted(set(CORE_LINK.findall(prose))):
            if pinned and pinned != version:
                errors.append(f"{lang}: links UZ Core {pinned}/{name}.html, the IG depends on {version}")
            name = resource_name(name)
            if pkg and RESOURCE_PAGE.match(name) and not (
                os.path.exists(os.path.join(pkg, name + ".json"))
                or os.path.exists(os.path.join(pkg, "examples", name + ".json"))
            ):
                errors.append(f"{lang}: UZ Core {version} has no {name}")
        for f in sorted(set(re.findall(r"https://hl7\.org/fhir/R5/(valueset-[\w-]+)\.html", prose))):
            warnings.append(f"{lang}: links base FHIR {f}; check UZ Core does not bind its own value set there")
        if local is not None:
            for name in sorted({resource_name(n) for n in LOCAL_LINK.findall(prose)}):
                if name not in local:
                    errors.append(f"{lang}: links {name}.html but this IG builds no such resource")
        for stale in sorted(set(re.findall(r"UZ Core (?:version )?(\d+\.\d+\.\d+)", text))):
            if stale != version:
                errors.append(f"{lang}: mentions UZ Core {stale}, the IG depends on {version}")
    if "en" in anchors:
        for lang in ("ru", "uz"):
            if lang in anchors and anchors[lang] != anchors["en"]:
                errors.append(f"{lang}: anchors {anchors[lang]} differ from en {anchors['en']}")
    for e in errors:
        print("ERROR", e)
    for w in warnings:
        print("WARN ", w)
    print(f"{len(errors)} errors, {len(warnings)} warnings")
    return 1 if errors else 0


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    sys.exit(main(sys.argv[1]))
