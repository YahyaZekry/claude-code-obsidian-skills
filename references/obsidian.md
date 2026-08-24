# Obsidian Reference

Shared by every skill in this pack. Vault mechanics, syntax gotchas, and the safety rules that
apply whenever Claude writes into someone's notes.

Read the sections you need — you do not need all of it for every task.

---

## Finding the vault

A folder is a vault root if it contains a `.obsidian/` directory. Check for that before assuming
anything is a vault.

If it isn't obvious from context which vault is meant, **ask**. Don't guess, and don't default to
scanning everything — a whole-vault operation is slow and has a large blast radius.

## Convention files come first

Many vaults keep a root `CLAUDE.md` (or `README.md`, `_index.md`) documenting how the vault is
organised. **Read it before doing anything**, and read the `CLAUDE.md` inside the specific folder
you're about to write into, if one exists.

This matters more than it sounds. These files routinely explain that:

- files are organised by subject rather than by source type — so a new top-level folder grouped
  by *where content came from* actively fights the vault's design
- certain empty files are intentional placeholders, not stubs to clean up
- certain folders are meant to be empty when nothing is pending
- naming or language rules apply in one subtree and not others

Every one of those looks like a problem to a scanner and is not one. A convention file is the
difference between a useful report and a confidently wrong one.

## Wikilink mechanics

**Resolution is vault-wide by filename**, not folder-scoped. `[[Note Name]]` finds a uniquely
named file anywhere in the vault, no path needed. The direct consequence: two files sharing a
filename in different folders is a real collision, even when the folders are unrelated.

**Link to the relevant part, not the top of the file.** `[[Note#Heading]]` targets a heading,
`[[Note#^blockid]]` a specific block. A bare `[[Note]]` is only right when the whole note *is* the
relevant part — short, single-topic notes. On a long note, a bare link dumps the reader at the top
and makes them hunt, which is a link that technically exists and practically doesn't.

**Embeds** use the same syntax with a leading `!` — `![[Note]]`, `![[image.png]]`.

Two traps when checking whether a link is broken:

1. **Fenced code blocks.** Obsidian does not parse wikilinks inside ``` fences. Text that looks
   like a link there is not one, and reporting it as broken is a false positive.
2. **Unicode normalization.** Arabic, Hebrew, and accented filenames can be stored in NFC while
   the link text is NFD (or the reverse). The two are visually identical and compare unequal.
   Normalize both sides before declaring anything broken.

## Attachments

Attachments are referenced by filename like notes. To find whether one is orphaned, search its
exact filename across all `.md` files, excluding `.trash/` and `.obsidian/`.

Check every file individually. Spot-checking a sample and generalising produces wrong answers on
any vault with inconsistent naming — which is most of them.

## Markdown syntax

### Callouts

Native to Obsidian, no plugin needed:

```markdown
> [!warning] Custom Title
> Body text.
```

Common types: `note`, `tip`, `warning`, `danger`, `quote`, `info`, `success`, `question`, `bug`,
`example`. Add `-` after the type for collapsed-by-default, `+` for expanded.

### Mermaid

Native. Two gotchas that produce broken-looking diagrams:

- **`\n` does not break lines** inside a node label. Use `<br/>`.
- **`**bold**` in a plain quoted label renders as literal asterisks.** For emphasis, use a
  backtick markdown string: `` A["`**Bold**<br/>second line`"] ``.

For right-to-left content, `flowchart RL` reads more naturally than `LR`.

### Frontmatter

YAML between `---` fences at the very top of the file. Obsidian's Properties feature reads it, and
so does Bases. Keep it valid YAML — a broken block silently stops being parsed.

### Linter safety

Many vaults run the `obsidian-linter` community plugin, which reformats files on save. To avoid
your output being rewritten into a confusing diff: keep a blank line above and below every
heading, table, and fenced block, and keep frontmatter valid.

## Writing safely into a vault

A vault is someone's accumulated thinking, often over years. It is not a codebase with a git
history to fall back on — most vaults aren't versioned at all.

**Scope determines whether you confirm first.** A single-note edit is low-risk enough to just do
and report. A folder-wide or vault-wide batch is not — list what you intend to change, one line of
reasoning each, and get confirmation before writing anything.

**Report before fixing.** For anything diagnostic, present findings first and ask what to do with
each category as its own question. Don't bundle unrelated categories into one blanket approval.

**Never move, rename, or delete without asking.** Adding content inside an existing file is
recoverable by eye. Reorganising is not.

**Verify before asserting.** Never call files "identical", "duplicated", or "the same" without
actually comparing content. A shared filename, similar title, or matching line count is a lead,
not verification. Say plainly what you checked and what you're assuming.

**No invented output.** If no genuine connection, insight, or problem is found, say so. A null
result is a valid answer; padding to hit a number is not.

## Language and RTL

Vaults are often mixed-language. Don't force a link, compilation, or rename across languages on a
loose thematic echo.

For Arabic and other RTL content, the `obsidian-rtl` community plugin handles display. When
writing RTL content, note that directional arrows reverse: `←` reads as "leads to" in Arabic where
`→` does in English.
