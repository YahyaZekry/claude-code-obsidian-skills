---
name: vault-check
description: >
  Health check for an Obsidian vault — broken wikilinks, orphaned attachments, duplicate
  filenames, unrenamed pasted images, empty notes, misplaced content. Trigger when the user says
  "check my vault", "vault health check", "clean up obsidian", "lint the vault", "find broken
  stuff", or "is my vault organized". Report only — never auto-fix without asking first, since
  unreviewed automatic changes across a whole vault are hard to review after the fact.
---

# Vault Check

Scans an Obsidian vault for real problems and reports them, grouped and scannable, before
touching anything.

> **Vault mechanics, Obsidian syntax, and the safety rules for writing into someone's notes:**
> `references/obsidian.md`. Read it before your first write in a session.

## Which vault

Ask which vault if it isn't obvious from context. A folder is probably a vault root if it
contains a `.obsidian/` directory — check for that before assuming. If the vault has a root
`CLAUDE.md` (or similar convention file) documenting its folder structure, read it first; it
often explains naming/organization rules that would otherwise look like problems.

## Precision rule

Never describe files as "identical," "the same," or "duplicated" unless you've actually compared
their content (read both, or diff them). A shared filename, similar title, or matching line count
is not verification — it's a lead. Say plainly what you checked vs. what you're assuming. This
applies to every category below, but especially duplicate filenames and misplaced content.

## What to check

1. **Broken wikilinks** — every `[[Note Name]]` and `![[Note Name]]` in every `.md` file must
   resolve to a real file somewhere in the vault (Obsidian resolves wikilinks vault-wide by
   filename, not folder-scoped — a link doesn't need a path, just a unique filename match).
   Flag any that don't resolve. Watch for two false-positive traps: text inside fenced code
   blocks that merely *looks* like a wikilink (Obsidian doesn't parse links inside ``` fences),
   and Arabic/RTL or other Unicode filenames stored in a different normalization form (NFC vs
   NFD) than the link text — normalize both sides before declaring something broken.
2. **Orphaned attachments** — for every image/PDF/audio/video in the vault, search its exact
   filename across all `.md` files (excluding `.trash/` and `.obsidian/`). Zero hits = orphaned.
   Check every file individually — do not spot-check a sample and generalize from it, that
   produces wrong answers on vaults with inconsistent naming.
3. **Duplicate filenames** — since links resolve vault-wide by filename, two files with the same
   name in different folders is a real collision risk. Flag any duplicates (notes and
   attachments both). Check the actual content of each before reporting — same filename does not
   mean same content (e.g. a raw transcript, personal notes, and an organized writeup of the same
   lecture may intentionally reuse a name across pipeline stages). State clearly which you found:
   same name + same content (true duplicate), or same name + different content (a naming
   collision risk only, not a content problem) — these need different fixes.
4. **Generic/unrenamed attachments** — files still named `Pasted image ....png` or similar that
   ARE referenced by a note (so not orphaned) are candidates for a more descriptive rename. List
   them, don't rename without asking — a good name requires actually looking at the image's
   content first.
5. **Empty or near-empty notes** — `.md` files with no real content (0–1 lines after stripping
   frontmatter, or just a title).
6. **Obviously misplaced content** — a note/image whose actual subject matter doesn't match its
   folder. Only flag ones you've actually verified by reading the content — never guess from a
   filename alone, and don't assume a folder's scope without checking whether it has its own
   `CLAUDE.md` (or similar) explaining why content is organized the way it is.

## Process

1. `find` the vault fresh — do not rely on any prior conversation's memory of vault state; the
   user may reorganize independently between sessions.
2. Run the checks above.
3. Present a short report grouped like:
   ```
   ## Broken links (N)
   ## Orphaned attachments (N)
   ## Duplicate filenames (N)
   ## Unrenamed-but-real attachments (N)
   ## Empty notes (N)
   ## Possibly misplaced (N) — only items you actually verified
   ```
   Each item: the file path and the specific problem. Keep it scannable, not a wall of text.
4. Do not move, rename, or delete anything yet. Ask what to do with each category as its own
   question, with options specific to that category's actual findings — do not bundle multiple
   categories into a single blanket question (or let the user say "fix all of it" — but the
   report comes first).
