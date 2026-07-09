# research

Researches a topic on the web and files the findings as one clean, well-cited note in the right folder of your Obsidian vault.

## Why

"Research this and save it somewhere" is a common enough request that it's worth a dedicated skill instead of ad-hoc prompting each time. This one handles the parts that are easy to skip under time pressure: checking multiple rounds of sources, dating them, being explicit about confidence level instead of hedging in prose, and filing the result where it actually belongs instead of inventing a new folder for it.

## What it does

1. Figures out which existing folder the topic belongs in — reads the vault's root `CLAUDE.md` (or similar) for the folder taxonomy if one exists, asks if it's genuinely ambiguous.
2. Searches the web in up to 3 rounds, preferring authoritative/primary sources over blogs and forums, and noting how recent each source is.
3. Labels claims **high** / **medium** / **low** confidence instead of hedging with vague language.
4. Writes one well-structured, cited note — not a scattered pile of stub pages.
5. Checks whether an existing note already covers related ground, and links to it (see the `connect` skill) instead of duplicating it.

## Usage

```
research this for me
look into X
find out about X and save it
/research topic
```

## Install

```bash
claude skill install research.skill
```

## Source

See [SKILL.md](SKILL.md) for the full skill definition.
