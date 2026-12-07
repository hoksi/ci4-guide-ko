import re
import sys
from pathlib import Path

from bs4 import BeautifulSoup

ROOT = Path(__file__).parent
DOCS = ROOT / "docs"
SITE = ROOT / "site"

HEADING_RE = re.compile(r"^(#{1,6})\s+(.*)$")
ATTR_RE = re.compile(r"\{:\s*#([\w-]+)\s*\}\s*$")


def english_ids(html_path: Path) -> list[str]:
    soup = BeautifulSoup(html_path.read_text(encoding="utf-8"), "html.parser")
    content = soup.find(class_="md-content") or soup
    ids = []
    for tag in content.find_all(re.compile(r"^h[1-6]$")):
        if tag.get("id"):
            ids.append(tag["id"])
    return ids


def pin_file(md_path: Path, ids: list[str]) -> tuple[int, int]:
    lines = md_path.read_text(encoding="utf-8").splitlines()
    out = []
    idx = 0
    applied = 0
    in_code_fence = False
    for line in lines:
        if line.strip().startswith("```"):
            in_code_fence = not in_code_fence
            out.append(line)
            continue
        m = HEADING_RE.match(line) if not in_code_fence else None
        if m:
            if ATTR_RE.search(line):
                out.append(line)
                idx += 1
            elif idx < len(ids):
                out.append(f"{line} {{: #{ids[idx]} }}")
                applied += 1
                idx += 1
            else:
                out.append(line)
                print(f"  WARNING [{md_path}]: no English id left for heading: {line!r}", file=sys.stderr)
        else:
            out.append(line)
    leftover = len(ids) - idx
    if leftover > 0:
        print(f"  WARNING [{md_path}]: {leftover} unused English ids (heading count mismatch)", file=sys.stderr)
    md_path.write_text("\n".join(out) + "\n", encoding="utf-8")
    return applied, leftover


def main():
    total_applied = 0
    total_mismatched_files = 0
    en_files = sorted(DOCS.rglob("*.md"))
    for en_path in en_files:
        rel = en_path.relative_to(DOCS)
        if rel.name.endswith(".ko.md"):
            continue
        ko_path = en_path.with_name(en_path.stem + ".ko.md")
        if not ko_path.exists():
            continue
        html_path = SITE / rel.with_suffix(".html")
        if not html_path.exists():
            print(f"skip (no English build output): {rel}")
            continue
        ids = english_ids(html_path)
        applied, leftover = pin_file(ko_path, ids)
        if leftover:
            total_mismatched_files += 1
        total_applied += applied
    print(f"\nTotal headings pinned: {total_applied}")
    print(f"Files with heading-count mismatch: {total_mismatched_files}")


if __name__ == "__main__":
    main()
