#!/usr/bin/env bash
# PreToolUse guard for Write/Edit inside an Obsidian vault.
#
# Vault CLAUDE.md files routinely document conventions that make correct-looking edits wrong:
# intentional empty files, folders meant to stay empty, organise-by-subject rules. Agents forget
# to read them. This reminds them, once per target folder, before the write lands.
#
# Never blocks. Emits context or stays silent.

set -uo pipefail

payload=$(cat)

# Extract the target path without requiring jq.
path=$(printf '%s' "$payload" | sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -1)
[ -n "$path" ] || exit 0

# Walk up looking for a vault root (.obsidian/). Stop at / or after 40 levels.
dir=$(dirname "$path")
vault=""
depth=0
while [ "$dir" != "/" ] && [ "$dir" != "." ] && [ $depth -lt 40 ]; do
    if [ -d "$dir/.obsidian" ]; then
        vault="$dir"
        break
    fi
    dir=$(dirname "$dir")
    depth=$((depth + 1))
done
[ -n "$vault" ] || exit 0

# Collect convention files: the vault root's, and the target folder's if different.
notes=""
[ -f "$vault/CLAUDE.md" ] && notes="$vault/CLAUDE.md"

folder=$(dirname "$path")
if [ "$folder" != "$vault" ] && [ -f "$folder/CLAUDE.md" ]; then
    notes="${notes:+$notes and }$folder/CLAUDE.md"
fi
[ -n "$notes" ] || exit 0

msg="Writing into the Obsidian vault at ${vault}. Read ${notes} first if you have not already this session — it documents conventions (intentional empty files, folders meant to stay empty, organise-by-subject rules) that make otherwise-correct edits wrong."

# Escape for JSON embedding.
esc=$(printf '%s' "$msg" | sed 's/\\/\\\\/g; s/"/\\"/g')

printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","additionalContext":"%s"}}\n' "$esc"
exit 0
