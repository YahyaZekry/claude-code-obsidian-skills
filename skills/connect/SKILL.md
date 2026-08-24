---
name: connect
description: >
  Add real [[wikilinks]] between notes in an Obsidian vault, based on actually reading note
  content — not embeddings/vector similarity (embedding-based "related notes" plugins tend to
  surface weak, generic matches regardless of the underlying model). Trigger when the user says
  "connect my notes", "find connections", "link this to related notes", or "add links".
---

# Connect

Reads notes and draws real links between ones that actually relate — the thing embedding-based
Obsidian plugins are typically bad at.

> **Vault mechanics, Obsidian syntax, and the safety rules for writing into someone's notes:**
> `references/obsidian.md`. Read it before your first write in a session.

## Scope

The user gives you either:
- A single note ("connect this note")
- A folder ("connect everything in Projects/")
- Nothing specific → ask which note/folder, don't guess the whole vault (too slow, too broad)

## Process

1. Read the target note(s) fully.
2. Identify the real concepts/topics/claims in it — not just keywords.
3. Search the vault (`grep`/`find` for candidate terms, then actually **read** the candidates)
   for existing notes that genuinely relate — same topic, contradicts it, extends it, is a
   prerequisite for it, etc. Surface-level word overlap is not enough; the connection has to
   make sense if you explain it in one sentence. For each candidate, pin down *which specific
   heading, section, or paragraph* in the target note is the actually-relevant part — "this note
   relates somehow" is not enough to act on.
4. **Single note**: apply the edits directly, then report briefly (see step 6).
   **Folder** (multiple notes): this is a bulk operation across many files at once — too large a
   blast radius to apply silently. List the connections found first (note A ↔ note B, one-line
   reason each) and get confirmation before writing anything. Apply only after the user confirms.
5. For each connection (once confirmed, for folder-scope runs):
   - Add a `[[wikilink]]` inline, at the point in the text where it's actually relevant — not a
     dumped list of links at the bottom with no context.
   - **Link to the specific heading or block, not just the note**: `[[Note#Heading]]` or
     `[[Note#^blockid]]`. A bare `[[Note]]` is only correct when the whole note IS the relevant
     part (short, single-topic notes). On a long or multi-topic note, a bare link just dumps the
     reader at the top and makes them go hunting — that's a useless connection, not a real one.
   - If the two notes meaningfully disagree or contradict each other, flag it explicitly (e.g.
     a short callout noting the contradiction) rather than silently linking past it.
6. Report what you linked and why, briefly, so it can be checked.

## Don't

- Don't invent a connection to hit some target number of links. No genuine connection found is a
  valid outcome — say so.
- Don't touch folder structure or rename anything — this skill only adds links inside existing
  files.
- Don't link across languages awkwardly (e.g. don't force a note in one language to link to an
  unrelated note in another language just because of a loose thematic echo).
- Don't link to the top of a long or multi-topic note as a substitute for finding the actual
  heading or block that matches — the reader still has to go search for the relevant part, which
  defeats the point.
- Don't run a folder-wide batch of edits without confirming the connection list first. Single-note
  scope is low-risk enough to just do; whole-folder scope is not.
