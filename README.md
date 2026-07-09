# Claude Code Obsidian Skills

A collection of custom skills for [Claude Code](https://claude.ai/code) that turn it into a real Obsidian vault assistant — research that files itself correctly, health checks that catch what plugins miss, and links between notes based on actually reading them.

Sibling repo: [claude-code-skills](https://github.com/YahyaZekry/claude-code-skills) has the general-purpose skills (not Obsidian-specific).

> **⚠️ Testing phase.** All skills in this repo are actively being tested and refined. Expect
> behavior, structure, and skill boundaries to keep changing over the next couple of weeks as
> real usage turns up rough edges — treat these as working drafts, not finished tools.

## Available Skills

| Skill | Description | Install |
|-------|-------------|---------|
| [research](skills/research/SKILL.md) | Researches a topic on the web and files one clean, well-cited note in the right vault folder | [Download](research.skill) |
| [connect](skills/connect/SKILL.md) | Adds real `[[wikilinks]]` between notes based on reading them, not embedding similarity | [Download](connect.skill) |
| [vault-check](skills/vault-check/SKILL.md) | Health check for the vault — broken links, orphaned attachments, duplicate filenames, and more | [Download](vault-check.skill) |
| [kunnasha](skills/kunnasha/SKILL.md) | Builds a themed كناشة الفوائد — an anthology of scattered insights on a theme, gathered from many notes | [Download](kunnasha.skill) |

## Installation

### Option 1 — Install from this repo
```bash
# Clone the repo
git clone https://github.com/YahyaZekry/claude-code-obsidian-skills.git

# Install a skill (from the repo root)
claude skill install ./claude-code-obsidian-skills/vault-check.skill
```

### Option 2 — Direct download
Download the `.skill` file and install:
```bash
claude skill install vault-check.skill
```

## Usage

Once installed, invoke a skill by describing what you want:

```
research this for me
connect my notes
check my vault
make a kunnasha about X
```

## Skills Overview

### `research`
Researches a topic on the web and files the findings as one clean, well-cited note in the right subject folder — not a scattered pile of stub pages. Multi-round search, source dating, explicit confidence labels (high/medium/low) instead of hedged prose.

**Trigger:** `research this for me`, `look into X`, `find out about X and save it`, `/research topic`

---

### `connect`
Reads a note (or a whole folder of them) and adds real `[[wikilinks]]` to notes that genuinely relate — same topic, contradicts it, extends it, is a prerequisite for it. Links go to the specific heading or block that matches, not just the top of the target note. Folder-wide runs confirm the connection list before writing anything.

**Trigger:** `connect my notes`, `find connections`, `link this to related notes`, `add links`

---

### `vault-check`
Scans the vault for broken wikilinks, orphaned attachments, duplicate filenames (a real collision risk since Obsidian resolves links vault-wide), unrenamed pasted images that are actually in use, empty notes, and misplaced content. Reports only — never auto-fixes without asking first.

**Trigger:** `check my vault`, `vault health check`, `clean up obsidian`, `lint the vault`, `find broken stuff`, `is my vault organized`

---

### `kunnasha`
Builds a themed كناشة الفوائد — gathers scattered insights, quotes, and characterizations about a theme from across many notes into one curated anthology, organized by facet, each fragment traced back to its source. Not a glossary (one term, one definition) — for themes no single note fully covers. Preserves exact quotes from primary source text; only the connective framing is freshly written. Says explicitly what's left out rather than pretending a first pass is complete.

**Trigger:** `build a wiki for X`, `make a kunnasha about X`, `compile what I have on X`, `gather the fawaid on X`

## Contributing

PRs welcome. Each skill lives in `skills/<name>/SKILL.md`. The `.skill` files at the root are the packaged installable versions (ZIP archives).
