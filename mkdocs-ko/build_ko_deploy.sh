#!/usr/bin/env bash
# Builds a Korean-only MkDocs site (no i18n plugin, no /ko/ prefix) for
# deployment: stages a copy of docs/ with every *.md promoted from its
# *.ko.md sibling (English dropped), then builds with mkdocs.deploy.yml.
set -euo pipefail
cd "$(dirname "$0")"

STAGE=deploy_stage
rm -rf "$STAGE"
mkdir -p "$STAGE/docs"

# Copy everything except markdown first (assets, nav, overrides, etc).
rsync -a --exclude='*.md' docs/ "$STAGE/docs/"

missing=0
while IFS= read -r -d '' en; do
  rel="${en#docs/}"
  ko="docs/${rel%.md}.ko.md"
  dest="$STAGE/docs/$rel"
  mkdir -p "$(dirname "$dest")"
  if [ -f "$ko" ]; then
    cp "$ko" "$dest"
  else
    echo "MISSING ko translation, skipping: $rel" >&2
    missing=$((missing + 1))
  fi
done < <(find docs -iname "*.md" ! -iname "*.ko.md" -print0)

if [ "$missing" -gt 0 ]; then
  echo "WARNING: $missing page(s) had no Korean translation and were omitted." >&2
fi

# Pages out of scope for this pass (currently just changelogs/) don't
# exist in the staged docs, so strip any nav entry that points at a
# missing file — matched by PATH EXISTENCE, not by title text, so this
# keeps working regardless of what language the nav title is in.
.venv/bin/python - <<'PY'
from pathlib import Path

import yaml

stage_docs = Path("deploy_stage/docs")
path = stage_docs / ".nav.yml"
with open(path, encoding="utf-8") as f:
    data = yaml.safe_load(f)


def page_exists(target: str) -> bool:
    return (stage_docs / target).is_file()


def prune(items):
    out = []
    for item in items:
        if isinstance(item, dict):
            new_item = {}
            for key, value in item.items():
                if isinstance(value, list):
                    pruned = prune(value)
                    if pruned:
                        new_item[key] = pruned
                elif isinstance(value, str):
                    if page_exists(value):
                        new_item[key] = value
                else:
                    new_item[key] = value
            if new_item:
                out.append(new_item)
        elif isinstance(item, str):
            if page_exists(item):
                out.append(item)
        else:
            out.append(item)
    return out


data["nav"] = prune(data["nav"])
with open(path, "w", encoding="utf-8") as f:
    yaml.safe_dump(data, f, allow_unicode=True, sort_keys=False)
print("Pruned nav.yml entries pointing at pages missing from this build.")
PY

echo "--- staged docs ready, building with mkdocs.deploy.yml ---"
.venv/bin/mkdocs build -f mkdocs.deploy.yml -d site-ko-deploy
echo "--- done, output in site-ko-deploy/ ---"
