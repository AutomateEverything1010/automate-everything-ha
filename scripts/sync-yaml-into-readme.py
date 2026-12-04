#!/usr/bin/env python3
"""Copies each project's YAML into its README, between the YAML:START / YAML:END markers,
so the README always shows exactly the real file.

    python3 scripts/sync-yaml-into-readme.py          # update READMEs
    python3 scripts/sync-yaml-into-readme.py --check  # fail if any README is out of date
"""
import pathlib, re, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
BLOCK = re.compile(r"(<!-- YAML:START[^>]*-->)\n.*?(<!-- YAML:END -->)", re.S)
stale = []

for readme in sorted(ROOT.glob("*/README.md")):
    text = readme.read_text(encoding="utf-8")
    if "<!-- YAML:START" not in text:
        continue
    yaml_file = readme.parent / f"{readme.parent.name}.yaml"
    body = yaml_file.read_text(encoding="utf-8").rstrip("\n")
    new = BLOCK.sub(lambda m: f"{m.group(1)}\n\n```yaml\n{body}\n```\n\n{m.group(2)}", text)
    if new != text:
        stale.append(readme.relative_to(ROOT))
        if "--check" not in sys.argv:
            readme.write_text(new, encoding="utf-8")

if "--check" in sys.argv and stale:
    print("✗ README out of date with its YAML: " + ", ".join(map(str, stale)))
    print("  Run: python3 scripts/sync-yaml-into-readme.py")
    sys.exit(1)
print("✓ READMEs show the latest YAML" if "--check" in sys.argv else f"Updated: {[str(s) for s in stale] or 'nothing'}")
