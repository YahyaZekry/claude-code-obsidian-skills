# vault-check

A repeatable health check for an Obsidian vault — finds broken links, orphaned attachments, duplicate filenames, and other real problems, and reports them before touching anything.

## Why

Vaults rot quietly. Notes get moved, images get pasted and forgotten, two files end up with the same name in different folders — and because Obsidian resolves `[[wikilinks]]` vault-wide by filename, that last one is a real collision risk, not just clutter. None of this shows up until a link quietly breaks or a search turns up the wrong file.

This skill turns the manual "let me go check everything" pass into something repeatable, and it never auto-fixes — the report always comes first, so you decide what actually needs fixing.

## What it checks

1. **Broken wikilinks** — every `[[link]]` resolves to a real file somewhere in the vault
2. **Orphaned attachments** — images/PDFs/audio/video that no note references anymore
3. **Duplicate filenames** — same name in different folders, a real collision risk given vault-wide link resolution
4. **Generic/unrenamed attachments** — `Pasted image 2024....png` files that are actually used and deserve a descriptive name
5. **Empty or near-empty notes** — stubs with no real content
6. **Misplaced content** — a note whose subject doesn't match its folder (only flagged after actually reading it, never guessed from the filename)

## Usage

```
check my vault
vault health check
clean up obsidian
lint the vault
find broken stuff
is my vault organized
```

## Install

```bash
claude skill install vault-check.skill
```

## Source

See [SKILL.md](SKILL.md) for the full skill definition.
