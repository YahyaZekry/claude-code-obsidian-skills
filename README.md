# Claude Code Obsidian Skills

A collection of custom skills for [Claude Code](https://claude.ai/code) that turn it into a real Obsidian vault assistant — links between notes based on actually reading them, themed anthologies compiled from scattered sources, and health checks that catch what plugins miss.

Sibling repo: [claude-code-skills](https://github.com/YahyaZekry/claude-code-skills) has the general-purpose skills (not Obsidian-specific).

> **⚠️ Testing phase.** All skills in this repo are actively being tested and refined. Expect
> behavior, structure, and skill boundaries to keep changing over the next couple of weeks as
> real usage turns up rough edges — treat these as working drafts, not finished tools.

## Available Skills

| Skill | Description | Install |
|-------|-------------|---------|
| [connect](skills/connect/SKILL.md) | Adds real `[[wikilinks]]` between notes based on reading them, not embedding similarity | [Download](connect.skill) |
| [vault-check](skills/vault-check/SKILL.md) | Health check for the vault — broken links, orphaned attachments, duplicate filenames, and more | [Download](vault-check.skill) |
| [kunnasha](skills/kunnasha/SKILL.md) | Builds a themed كناشة الفوائد — an anthology of scattered insights on a theme, gathered from many notes | [Download](kunnasha.skill) |

## Installation

### Option 1 — Install the plugin (recommended)

Installs all three skills at once, plus the shared reference and the vault guard, and updates as a
single unit.

```bash
claude plugin marketplace add YahyaZekry/claude-code-obsidian-skills
claude plugin install obsidian-skills
```

### Option 2 — Install a single skill

If you only want one, each skill is also packaged standalone. The bundles are self-contained —
the shared reference is copied in at build time.

```bash
git clone https://github.com/YahyaZekry/claude-code-obsidian-skills.git
claude skill install ./claude-code-obsidian-skills/vault-check.skill
```

Or download the `.skill` file directly and install it:

```bash
claude skill install vault-check.skill
```

## Usage

Once installed, invoke a skill by describing what you want:

```
connect my notes
check my vault
make a kunnasha about X
```

## Skills Overview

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

## What the plugin adds

Beyond bundling the three skills together:

**A shared reference** (`references/obsidian.md`) — vault detection, wikilink resolution rules and
the two false-positive traps (code fences, Unicode NFC/NFD), attachment lookup, callout and
Mermaid syntax gotchas, linter safety, and the confirm-before-bulk-write rules. One source of
truth instead of the same knowledge drifting across three skills.

**A vault guard hook** — before any Write or Edit inside a vault, it checks whether the vault root
or the target folder has a `CLAUDE.md` and reminds Claude to read it first. Those files routinely
document conventions that make otherwise-correct edits wrong: intentional empty files, folders
meant to stay empty, organise-by-subject rules. Skills alone can't enforce this; a hook can. It
never blocks a write, and stays silent outside vaults.

## Repo layout

```
.claude-plugin/plugin.json   Plugin manifest
skills/<name>/SKILL.md       Skill sources — edit these
references/obsidian.md       Shared reference — edit this, not the copies in bundles
hooks/                       Vault guard hook + config
build.sh                     Rebuilds the .skill bundles from skills/
*.skill                      Generated standalone bundles — do not edit by hand
```

Run `./build.sh` after changing any skill or the shared reference.

## Contributing

PRs welcome. Each skill lives in `skills/<name>/SKILL.md`. The `.skill` files at the root are the packaged installable versions (ZIP archives).
