#!/usr/bin/env bash
# Rebuild the standalone .skill bundles from skills/.
#
# The plugin serves references/obsidian.md from the repo root, shared by all skills. A standalone
# bundle has no plugin root, so the shared reference is copied into each bundle at build time.
# That copy is a generated artifact — edit references/obsidian.md, never the copy inside a .skill.

set -euo pipefail
cd "$(dirname "$0")"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

for dir in skills/*/; do
    name=$(basename "$dir")
    staging="$tmp/$name"
    mkdir -p "$staging/references"
    cp "$dir/SKILL.md" "$staging/"
    [ -f "$dir/README.md" ] && cp "$dir/README.md" "$staging/"
    [ -d "$dir/references" ] && cp -r "$dir/references/." "$staging/references/"
    cp references/obsidian.md "$staging/references/"
    rm -f "$name.skill"
    ( cd "$tmp" && zip -q -r "$OLDPWD/$name.skill" "$name" )
    echo "built $name.skill"
done
