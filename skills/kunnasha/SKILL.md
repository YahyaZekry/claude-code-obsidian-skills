---
name: kunnasha
description: >
  Builds a themed كناشة الفوائد — an anthology gathering scattered فوائد (insights, quotes,
  characterizations) about a theme from across many notes in an Obsidian vault, organized by
  facet, each traced back to its source. Not a glossary definition of one term — a curated
  compilation of the different angles multiple sources bring to a broader theme. Trigger when the
  user says "build a wiki for X", "make a kunnasha about X", "compile what I have on X", or
  "gather the fawaid on X".
---

# Kunnasha

Named after كناشة الفوائد, the classical scholar's scrapbook: fragments of insight extracted
while reading, gathered under a theme (often alphabetically or thematically), each traced back
to where it came from. The point is curation, not definition — a كناشة on a virtue doesn't answer
"what is it" with one canonical sentence; it gathers what a dozen different sources each said
about a facet of it, so the whole is richer than any single source.

**This is not a glossary/dictionary skill.** A term with one settled technical definition doesn't
need a كناشة — a plain cross-reference from `connect` handles that fine, since there's only one
answer to reference. Reach for `kunnasha` when the target is a *theme*, *virtue*, or *topic* that
no single source defines completely — one that's addressed, described, or exemplified piecemeal
across many notes, often narratively or devotionally rather than technically.

> **Vault mechanics, Obsidian syntax, and the safety rules for writing into someone's notes:**
> `references/obsidian.md`. Read it before your first write in a session.

## Scope

Same as `connect`: a single note, a folder, or (if nothing is specified) ask rather than guess
the whole vault. Given a theme name directly, search for every note that touches it rather than
requiring the user to enumerate sources.

## Process

1. Read the target note(s) fully, or search the vault for notes touching the given theme.
2. For each source, pull out the fragments that are actually about the theme — a quote, a
   distilled insight, a characterization — not the whole note. Note which specific sub-facet
   each fragment illustrates (a compilation naturally sorts into sub-headings by facet — don't
   force one flat list).
3. Check whether a كناشة for this theme already exists (check for an existing
   `كناشة الفوائد`-style folder, or ask once if none exists yet for that subject area, then
   remember it — same as `connect`'s and `vault-check`'s folder conventions).
4. **Single note/folder**: list which sources will feed the compilation and confirm before
   writing — this creates a new file, not just edits inside existing ones.
5. Write the compilation, organized by facet/sub-theme:
   - Preserve exact quotes for primary text — these aren't paraphrased, they're the source
     material. What gets synthesized is the *connective insight* around each quote: why it
     matters, what it shows, how it relates to the facet it's filed under.
   - Cite the source note for every fragment (`[[Note]]` or `[[Note#Heading]]`).
   - If reading the sources together reveals something no single source states outright, say so
     explicitly — that cross-source synthesis is the whole point of doing this instead of reading
     each note alone.
   - Say plainly what's NOT included yet if the theme has more sources than were covered in this
     pass. A كناشة grows over sessions; it doesn't have to claim completeness on the first draft.
6. Report what was compiled, from which sources, and what's left to add later.

## Don't

- Don't build a كناشة for a term that has one settled technical definition — that's a glossary
  entry, not an anthology; a cross-reference via `connect` is the right tool.
- Don't paraphrase or alter direct quotes from primary source text — quote them exactly, only
  the surrounding framing is yours to write.
- Don't force a single flat merged definition — organize by facet, preserve the source-by-source
  texture, that's what distinguishes this from a glossary entry.
- Don't claim a compilation is complete when it isn't — say what's left out and why.
- Don't run this across a whole folder/vault without confirming which sources will feed it first.
