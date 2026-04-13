---
name: research-citations
description: Citation tools for sociological research — search Google Scholar, convert DOIs to BibTeX, and format/clean .bib files. Use when searching for literature, building a bibliography, or validating existing citations.
allowed-tools: [Read, Write, Edit, Bash]
---

# Research Citations

Three tools for managing citations in sociological research:

1. **Google Scholar search** — find papers by keyword, author, or topic
2. **DOI → BibTeX** — convert one or many DOIs to formatted BibTeX entries via CrossRef
3. **Format/clean .bib files** — sort, deduplicate, and fix common formatting errors

Citations and bibliographies should be saved to `research/memos/` or alongside the document that uses them, per CLAUDE.md conventions. ASA citation style is the default for this project.

---

## Scripts

All scripts are in `.claude/skills/research-citations/scripts/`. Run them from the project root.

### 1. Google Scholar search

```bash
python .claude/skills/research-citations/scripts/search_google_scholar.py \
  "your search query" \
  --limit 20 \
  --output results.json
```

Options:
- `--limit N` — number of results (default 50; use 10–20 for quick scans)
- `--year-start YYYY` / `--year-end YYYY` — filter by date range
- `--sort-by citations` — sort by citation count instead of relevance
- `--format bibtex` — output BibTeX directly instead of JSON
- `--output FILE` — save to file instead of printing

Requires: `pip install scholarly`

---

### 2. DOI to BibTeX

```bash
# Single DOI
python .claude/skills/research-citations/scripts/doi_to_bibtex.py 10.1177/0735275120926213

# Multiple DOIs
python .claude/skills/research-citations/scripts/doi_to_bibtex.py \
  10.1177/0735275120926213 \
  10.1177/0891243219853753 \
  --output research/memos/refs.bib

# From a file of DOIs (one per line)
python .claude/skills/research-citations/scripts/doi_to_bibtex.py \
  --input dois.txt \
  --output research/memos/refs.bib
```

Uses CrossRef content negotiation — no API key needed. Works for any journal article with a DOI.

---

### 3. Format and clean a .bib file

```bash
# Sort by year, remove duplicates, fix page ranges and DOI formatting
python .claude/skills/research-citations/scripts/format_bibtex.py \
  research/memos/refs.bib \
  --deduplicate \
  --sort year \
  --descending \
  --output research/memos/refs_clean.bib
```

Options:
- `--deduplicate` — remove entries with the same DOI or citation key
- `--sort key|year|author|title` — sort order
- `--descending` — reverse sort
- `--no-fix` — skip auto-fixing page ranges, DOI prefixes, author separators

---

## Typical workflow

```bash
# 1. Search for papers
python .claude/skills/research-citations/scripts/search_google_scholar.py \
  "epistemic injustice sociology race" --limit 15

# 2. Convert DOIs from results you want to keep
python .claude/skills/research-citations/scripts/doi_to_bibtex.py \
  10.1177/0735275120926213 \
  10.1177/0891243219853753 \
  --output research/memos/refs.bib

# 3. Clean the .bib file
python .claude/skills/research-citations/scripts/format_bibtex.py \
  research/memos/refs.bib --deduplicate --sort year --descending
```

---

## Notes

- Google Scholar results include citation counts — useful for identifying seminal work quickly
- CrossRef BibTeX (via DOI lookup) is more accurate than Scholar metadata; prefer DOI conversion when you know the DOI
- The lit search memos (`research/memos/lit_search_*.md`) already contain BibTeX entries for verified works — run format_bibtex.py to clean them if needed
- Mark any entry you cannot verify as `[UNVERIFIED — check before citing]` per project conventions

## Instructions for use

When the user invokes `/research-citations`, read this file and the ARGUMENTS passed, then:

- If the request is a **search**, run `search_google_scholar.py` with appropriate flags and present results as a readable table with title, authors, year, journal, and citation count.
- If the request is a **DOI conversion**, run `doi_to_bibtex.py` and display the resulting BibTeX.
- If the request is to **format or clean a .bib file**, run `format_bibtex.py` with appropriate flags.
- For any other citation task (validating, extracting metadata from URLs), use the full `citation-management` skill instead.
