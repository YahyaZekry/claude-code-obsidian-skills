---
name: research
description: >
  Research a topic on the web and file the findings as one clean, well-cited note in the right
  subject folder of an Obsidian vault. Trigger when the user says "research this for me", "look
  into X", "find out about X and save it", or "/research topic".
---

# Research

Does the actual research work and files a real note into the vault — covers "sometimes I do
research" without needing a separate framework.

## Process

1. Figure out which existing top-level folder the topic belongs in. Check the vault's root
   `CLAUDE.md` (or similar convention file) if one exists — it usually documents the folder
   taxonomy. If there's no such file, infer from the existing folder names, and if it's genuinely
   ambiguous, ask once rather than guessing (misfiled notes are annoying to untangle later).
2. Check the destination folder's own `CLAUDE.md` if one exists — it may set language or template
   rules for that specific area (e.g. some subject folders may expect a particular language or
   frontmatter format different from the vault's default).
3. Search the web, up to 3 rounds:
   - Prefer authoritative sources: official docs/sites, established publications, peer-reviewed
     or primary sources over blogs/forums.
   - Note each source's date. Treat anything over ~3 years old on a fast-moving topic as
     potentially stale.
   - Do not cite Reddit/forum posts or undated pages as anything but pointers to a primary
     source.
4. Label claims by confidence when writing:
   - **high** — multiple independent authoritative sources agree
   - **medium** — one good source, or partial agreement
   - **low** — speculation/opinion/single informal source — say so explicitly, don't hedge with
     vague language instead ("it seems", "might be")
5. Write **one** well-structured note (not a fragmented pile of 8-15 pages — file by subject, not
   by wiki taxonomy). Cite sources inline for non-obvious claims. Keep it as long as the topic
   actually needs.
6. Check quickly whether any existing note in that folder already covers related ground — if so,
   consider whether to link to it (see the `connect` skill) rather than duplicating it.
7. Report: what note was created, where, and a one-paragraph summary of the key findings.

## Don't

- Don't create the note before research is actually done — no placeholder/stub pages.
- Don't invent a folder structure for the topic (no new taxonomy, no `wiki/entities` style
  splitting) — one note, in an existing folder.
