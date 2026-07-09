# kunnasha

Builds a themed كناشة الفوائد in your Obsidian vault — a curated anthology gathering scattered insights about a theme from many notes, organized by facet, each traced back to its source.

## Why this isn't just another glossary skill

A glossary answers "what does this term mean" — one definition, one canonical answer. A كناشة (kunnasha) is different: it's the classical scholar's scrapbook practice of collecting فوائد (insights, quotes, characterizations) about a *theme* as they're encountered across many different readings, gathered under that theme rather than left scattered. There's no single source that fully covers "qualities of a believer" or "the reformer's mindset" — but a dozen different notes each touch a facet of it. This skill pulls those facets together without flattening them into one merged, generic definition.

It's the same underlying idea as a Zettelkasten "permanent note," and this vault already had a working precedent for the *adjacent* glossary concept (`Health/Supplemntary/Concepts/` and `Glossary/`) — `kunnasha` is for the case that pattern doesn't cover: themes, not terms.

## What it does

1. Reads the target note(s), or searches the vault for everything touching a given theme.
2. Pulls out the fragments (quotes, distilled insights) actually about that theme — not whole notes — and sorts them by facet.
3. Checks for an existing كناشة-style folder for that subject before inventing a new one.
4. Writes the compilation: exact quotes preserved for primary source text, fresh synthesis only in the connective framing around them, every fragment traced back to its source.
5. Calls out anything the sources reveal only when read together — that cross-source synthesis is the actual point.
6. Says plainly what's left out, rather than pretending a first pass is complete.

## Usage

```
build a wiki for X
make a kunnasha about X
compile what I have on X
gather the fawaid on X
```

## Install

```bash
claude skill install kunnasha.skill
```

## Source

See [SKILL.md](SKILL.md) for the full skill definition.
