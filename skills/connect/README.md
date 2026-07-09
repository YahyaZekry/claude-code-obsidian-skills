# connect

Adds real `[[wikilinks]]` between notes in an Obsidian vault, based on actually reading them — not embedding/vector similarity.

## Why not just use an embedding-based "related notes" plugin

Because they tend to surface weak, generic matches — two notes that share a few words but don't actually relate, while missing the pair that genuinely does because the phrasing differs. This skill reads the target note, works out what it's actually claiming, then searches the vault and reads the candidates before deciding anything counts as a real connection. A "no genuine connection found" is a valid result — it doesn't pad the link count to look thorough.

## What makes a link "real" here

- The connection has to make sense in one sentence: same topic, contradicts it, extends it, is a prerequisite for it.
- The link goes exactly where it's relevant in the text — not a dumped list at the bottom.
- The link points at the specific heading or block that matches (`[[Note#Heading]]`), not just the note — a bare link to a long, multi-topic note just makes the reader go hunting.
- If two notes actually disagree, that gets flagged, not silently linked past.

## Scope

- One note: reads it, finds connections, applies them directly.
- A folder: bigger blast radius, so it lists the connections it found first (note ↔ note, one-line reason each) and waits for confirmation before writing anything.

## Usage

```
connect my notes
find connections
link this to related notes
add links
```

## Install

```bash
claude skill install connect.skill
```

## Source

See [SKILL.md](SKILL.md) for the full skill definition.
