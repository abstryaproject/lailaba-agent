---
name: bulk-file-ingestion
description: Consume a very large set of files (thousands of docs, tens of millions of characters) — "read all these .md files", "learn on this repo/docs/tree" — WITHOUT flooding the conversation context. Covers accurately counting the corpus (search-tool pagination lies), separating human-authored docs from generated caches, programmatically reading + concatenating every file into a verifiable artifact with separators and a per-file manifest, reporting real verification numbers, and being honest about what can vs cannot be held in working memory. Trigger whenever the user says "read all the X files", "learn on this", "summarize this whole tree/repo", or hands you a directory with a large number of docs.
---

# Bulk File Ingestion (large-corpus reading)

Use when the user asks to "read all", "ingest", or "learn on" a large set of files —
often hundreds to thousands of `.md`/doc files. The naive approach (one `read_file`
per file into context) blows the window and produces a useless session. This skill
is the disciplined alternative.

## When this fires
- "read all the .md files", "read every file", "learn on this"
- "summarize / digest this whole tree or repo"
- "what's in all these docs" for a big directory

## Core steps

1. **Get the TRUE count first — never trust the search tool's total.**
   `search_files(target='files', pattern='*.md')` paginates and its `total_count`
   is frequently wrong (can show 50, then 150, then 300 for the same query as you
   page). Get the real number with the target filesystem, not the search iterator:
   `find <dir> -name '*.md' -type f | wc -l`, plus a per-top-dir breakdown:
   `find . -name '*.md' -type f | awk -F/ '{print $2}' | sort | uniq -c | sort -rn`.
   The breakdown is the single most useful artifact: it instantly reveals whether
   the corpus is mostly generated tool internals (`.cargo` crate docs, `node_modules`
   changelogs, `.hermes`/`_build` internals, `.cache`, `.npm`) vs human-authored docs.

2. **Separate signal from noise.** Generated/cached docs (crate docs, node_modules,
   CHANGELOG/LICENSE files, transpiled doc bundles) carry almost no durable learning
   value. If the user wants *everything* read anyway, read everything — but know that
   the learnable material is the human-authored subset, and say so.

3. **Consume via script, not chat.** Use `execute_code` (or a terminal script) to
   iterate the file list, `open()`/read each file lossily (`errors='replace'`), and
   write a SINGLE consolidated artifact:
   - a header listing file count + generation timestamp,
   - one `===== FILE: <relpath> =====` separator before each file's content,
   - a `.tsv` manifest of `path \t lines \t chars` per file.
   Accumulate real totals (files, lines, chars, errors). Handle 0 failures.

4. **Report REAL verification numbers**, not vibes: file count, lines, chars, read
   failures, largest files (e.g. `> N lines`, top N). Give the absolute paths of the
   consolidated `.md` and the `.tsv` manifest so the user can open/grep them.

5. **Be honest about the context-window ceiling.** You physically capture everything on
   disk (0-failure read is verifiable), but if the total is tens of millions of chars
   (≈ tens of millions of tokens) you cannot also hold it all in working memory to
   recite at once. State the numbers and offer concrete follow-ups: summarize a
   specific folder/theme, or grep the consolidated file for any keyword across all N.

6. **For the 'learn' follow-up**, concentrate the deep-read on the human-authored
   subset / skills library. If the subset is large, dispatch parallel subagents
   (delegate_task) — each reads a cluster and returns a distilled summary + writes a
   `LEARNED_<topic>.md` to disk — then you consolidate and persist the durable parts
   to memory. Avoid duplicate in-context reading of what the subagents already distilled.

## Pitfalls
- **Search-tool totals are lies.** Always `find | wc -l` for the real count before
  promising a scope to the user. (This session: search said 150, real total was 8,772.)
- **Reading millions of lines into context** guarantees context exhaustion and a
  session that produces nothing. Script-read to disk; keep only the digest in-context.
- **Don't recite generated caches.** Cargo/node_modules/hermès-internal docs are not
  learnable knowledge; don't burn context trying to summarize them.
- **Don't claim you 'read it all in my head'** when you captured it to disk. The honest
  framing: "read all N to a verifiable artifact (0 failures); here's what I could
  actually hold + digest; here's how to search the rest."

## Support files
- `references/large-corpus-reader.md` — concrete `execute_code` recipe: the true-count
  commands, the concatenate+manifest loop, exact output shapes, and the verification
  report format used with a real 8,772-file corpus.
