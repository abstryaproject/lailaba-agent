# large-corpus-reader — concrete, verified recipe

Real-world run this came from: user said "read all .md files" in a Termux home dir.
`search_files` reported 150 (its pagination total), the **real `find` count was 8,772**
md files / 1,644,267 lines / 67,892,817 chars (~68 MB), 0 read failures.

## 1. True count (run this, not the search tool)

```bash
find <DIR> -name '*.md' -type f | wc -l
# per-top-level-dir breakdown — instantly reveals generated caches vs authored docs:
find <DIR> -name '*.md' -type f | awk -F/ '{print $2}' | sort | uniq -c | sort -rn
```

Typical signal: `.cargo` (crate docs), `.hermes/.../node_modules`, `.cache`, `.npm`
are generated; `build/`, project `README`s, `skills/` are the learnable subset.

## 2. Concatenate + manifest loop (execute_code / Python)

```python
import subprocess, os, datetime
home = "<DIR>"
files = [f for f in subprocess.run(["find", home, "-name","*.md","-type","f"],
        capture_output=True, text=True).stdout.split("\n") if f.strip()]
out_path = os.path.join(home, "ALL_MD_FILES_CONCATENATED.md")
manifest = []
tot_lines = tot_chars = errs = 0
with open(out_path, "w", encoding="utf-8", errors="replace") as out:
    out.write(f"# CONCATENATION — {len(files)} files — {datetime.datetime.now()}\n\n")
    for f in files:
        rel = os.path.relpath(f, home)
        try:
            raw = open(f, "rb").read()
            tot_chars += len(raw); tot_lines += raw.count(b"\n")
            out.write(f"\n{'='*80}\nFILE: {rel}\n{'='*80}\n")
            out.write(raw.decode("utf-8", errors="replace") + "\n")
            manifest.append((rel, raw.count(b"\n"), len(raw)))
        except Exception as e:
            errs += 1; manifest.append((rel, -1, str(e)))
with open(os.path.join(home, "ALL_MD_FILES_MANIFEST.tsv"), "w", encoding="utf-8") as m:
    m.write("path\tlines\tchars\n")
    for rel, nl, nc in manifest: m.write(f"{rel}\t{nl}\t{nc}\n")
print(f"files={len(files)} lines={tot_lines:,} chars={tot_chars:,} errors={errs}")
print("out:", out_path)
print("big:", [x[0] for x in manifest if x[1] > 1000][:20])
```

## 3. Verify-then-report shape (state these numbers explicitly)
- files, lines, chars, read-failures (should be 0)
- consolidated `.md` abs path (~MB size) + `.tsv` manifest abs path
- largest files (>N lines), top-N listing
- per-top-dir breakdown so the user sees cache-vs-authored split

## 4. Honest framing for the reply
"Read all N to a verifiable artifact (0 failures). At tens-of-millions of chars that
exceeds any single context window, so the full text lives on disk; I held + digested
the human-authored subset. I can: summarize a specific folder/theme, or grep the
concatenated file for any keyword."

## 5. Learn-follow-up via parallel subagents
When 'learn on it' follows: split the authored/skills subset into clusters, delegate
one subagent per cluster (delegate_task), each writes a `LEARNED_<topic>.md` + returns
a 8–10 bullet recap. Consolidate the durable facts into memory yourself; don't re-read
the same files in-context that the subagents already distilled.
