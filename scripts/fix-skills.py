#!/usr/bin/env python3
"""Make every bundled SKILL.md pass the Claude app's stricter upload checks.

Run from the repo root (sync.sh runs it automatically):  python3 scripts/fix-skills.py

Fixes only what is needed, and only the `description` field:
  * angle-bracket tags such as <X> are not allowed  ->  the brackets are removed
  * descriptions that are not valid YAML (e.g. an unquoted ": ")  ->  re-written as a quoted string
Exits non-zero if any skill still fails the checks afterwards.
"""
import json, os, re, sys

try:
    import yaml
except ImportError:
    sys.exit("fix-skills: needs PyYAML (pip install pyyaml)")

FM = re.compile(r"^---\n(.*?)\n---\n", re.S)


def desc_span(lines):
    """Return (start, end) line indexes of the description field in the frontmatter lines."""
    for i, line in enumerate(lines):
        if line.startswith("description:"):
            j = i + 1
            while j < len(lines) and (lines[j].startswith((" ", "\t")) or lines[j] == ""):
                j += 1
            return i, j
    return None


def clean(text):
    text = re.sub(r"<([^<>\n]*)>", r"\1", text)
    return text.replace("<", "").replace(">", "").strip()


def problems(skill_dir, name, fm_text):
    out = []
    try:
        fm = yaml.safe_load(fm_text) or {}
    except yaml.YAMLError as e:
        return [f"frontmatter is not valid YAML ({str(e).splitlines()[0]})"]
    n, d = str(fm.get("name", "")), str(fm.get("description", ""))
    if not re.fullmatch(r"[a-z0-9]+(-[a-z0-9]+)*", n) or len(n) > 64:
        out.append(f"bad name {n!r}")
    if n != name:
        out.append(f"name {n!r} does not match folder {name!r}")
    if not d:
        out.append("missing description")
    if "<" in d or ">" in d:
        out.append("description contains < or >")
    if len(d) > 1024:
        out.append(f"description is {len(d)} characters (max 1024)")
    return out


def main(root="."):
    skills = os.path.join(root, "skills")
    changed, failed = [], []
    for name in sorted(os.listdir(skills)):
        path = os.path.join(skills, name, "SKILL.md")
        if not os.path.isfile(path):
            continue
        text = open(path, encoding="utf-8").read()
        m = FM.match(text)
        if not m:
            failed.append((name, ["no frontmatter"]))
            continue
        fm_text = m.group(1)
        if problems(skills, name, fm_text):
            lines = fm_text.split("\n")
            span = desc_span(lines)
            if span:
                a, b = span
                block = "\n".join(lines[a:b])
                try:
                    value = yaml.safe_load(block)["description"]
                except Exception:
                    value = block.split(":", 1)[1].strip()
                value = clean(" ".join(str(value).split()))
                lines[a:b] = ["description: " + json.dumps(value, ensure_ascii=False)]
                fm_text = "\n".join(lines)
                text = "---\n" + fm_text + "\n---\n" + text[m.end():]
                open(path, "w", encoding="utf-8").write(text)
                changed.append(name)
        left = problems(skills, name, fm_text)
        if left:
            failed.append((name, left))
    for n in changed:
        print(f"fixed: {n}")
    for n, p in failed:
        print(f"STILL FAILING: {n}: {'; '.join(p)}")
    print(f"fix-skills: {len(changed)} fixed, {len(failed)} failing")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main(*sys.argv[1:]))
