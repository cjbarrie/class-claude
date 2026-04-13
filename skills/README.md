# Skills

These are the Claude Code skills for this course. Each skill is a slash command you invoke in the Claude Code terminal. The skill's `SKILL.md` contains the full prompt — read it to understand exactly what the skill does and what it expects.

To install all skills so Claude can use them, run from the project root:

```bash
./install.sh
```

---

## Research Design Pipeline

Run these in order. Each step builds on the previous and saves its output to `research/memos/` or `research/design/`.

| Step | Command | What it does | Output |
|------|---------|-------------|--------|
| 1 | `/question-sharpener [topic]` | Sharpens a broad topic into 3–5 tractable research questions, each with a mechanism and data requirement | `research/memos/questions_*.md` |
| 2 | `/lit-search [question or file]` | Maps the literature: key works, theoretical debates, empirical findings, gaps | `research/memos/lit_search_*.md` |
| 3 | `/theory-memo [framework or file]` | Scrutinises a theoretical framework: predictions, observable implications, vulnerabilities, alternatives | `research/memos/theory_memo_*.md` |
| 4 | `/hypotheses [file or focus]` | Derives falsifiable hypotheses from the mechanism; states disconfirmation conditions and confounds | `research/memos/hypotheses_v*.md` |
| 5 | `/methods-tradeoffs [file or methods]` | Trade-off matrix for candidate methods evaluated against the mechanism | `research/memos/methods_tradeoffs_*.md` |
| 6 | `/identification [file]` | Causal threats, identification strategies, exploitable variation, design recommendation | `research/memos/identification_*.md` |
| 7 | `/data-landscape [file]` | Maps existing datasets and primary collection options for this question | `research/memos/data_landscape_*.md` |
| 8 | `/research-design [file or topic]` | Synthesises all memos into a full, peer-review-ready design document | `research/design/design_v*.md` |
| 9 | `/methods-critic [file]` | Adversarial peer review — validity threats, weak claims, hostile referee objections | `research/design/critique_v*.md` |

---

## Citation Tools

Three tools accessed through `/research-citations` or run directly as scripts. The scripts live in `skills/research-citations/scripts/` (or `.claude/skills/research-citations/scripts/` after install).

**Prerequisite for Google Scholar search only:**
```bash
pip install scholarly
```
DOI conversion and `.bib` formatting have no external dependencies.

---

### 1. Google Scholar search

**Via Claude (natural language):**
```
/research-citations search Google Scholar for "state repression and protest tactics" — return 15 results sorted by citations
/research-citations search for "interaction ritual chains" published after 2015, limit 10
```

Claude will run the script with the appropriate flags and return a formatted table of results with title, authors, year, journal, and citation count.

**Direct script usage:**
```bash
python skills/research-citations/scripts/search_google_scholar.py "your query" [options]
```

**All options:**

| Flag | Default | What it does |
|------|---------|-------------|
| `"query"` | *(required)* | Search terms — use quotes for multi-word queries |
| `--limit N` | 50 | Number of results to return. Use 10–20 for a quick scan; up to 50 for a thorough search. Higher values are slower (Scholar rate-limits requests). |
| `--year-start YYYY` | *(none)* | Exclude papers published before this year |
| `--year-end YYYY` | *(none)* | Exclude papers published after this year |
| `--sort-by relevance\|citations` | `relevance` | `relevance` returns Scholar's default ranking; `citations` re-sorts results by citation count after retrieval — useful for finding seminal work |
| `--format json\|bibtex` | `json` | `json` returns full metadata; `bibtex` returns formatted `.bib` entries directly |
| `--output FILE` | *(stdout)* | Save results to a file instead of printing |
| `--use-proxy` | off | Route requests through a free proxy — try this if you hit rate-limit errors |

**Examples:**

```bash
# Quick scan — 10 most relevant results
python skills/research-citations/scripts/search_google_scholar.py \
  "epistemic injustice sociology" --limit 10

# Find seminal work — 20 results sorted by citation count
python skills/research-citations/scripts/search_google_scholar.py \
  "resource mobilization theory social movements" \
  --limit 20 --sort-by citations

# Recent work only — last 5 years, save to file
python skills/research-citations/scripts/search_google_scholar.py \
  "computational text analysis protest" \
  --limit 15 --year-start 2020 \
  --output research/memos/search_results.json

# Output BibTeX directly
python skills/research-citations/scripts/search_google_scholar.py \
  "Tilly repertoires contention" \
  --limit 10 --sort-by citations --format bibtex \
  --output research/memos/tilly_refs.bib
```

**A note on Scholar rate limiting:** Google Scholar blocks automated requests if you make too many in quick succession. The script adds a 2–5 second delay between requests automatically. If you get blocked, wait 10–15 minutes and try again with `--use-proxy`, or reduce `--limit`. For large literature searches, `/lit-search` (which uses Claude's web search rather than the script) is often more reliable.

---

### 2. DOI to BibTeX

Fetches accurate BibTeX from CrossRef using the DOI. More reliable than Scholar metadata — use this once you have a DOI from a search.

**Via Claude:**
```
/research-citations convert DOI 10.1177/0735275120926213 to BibTeX
/research-citations convert these DOIs to BibTeX and save to research/memos/refs.bib:
  10.1177/0735275120926213
  10.1177/0891243219853753
```

**Direct script:**
```bash
# Single DOI
python skills/research-citations/scripts/doi_to_bibtex.py 10.1177/0735275120926213

# Multiple DOIs, save to file
python skills/research-citations/scripts/doi_to_bibtex.py \
  10.1177/0735275120926213 \
  10.1177/0891243219853753 \
  --output research/memos/refs.bib

# From a text file with one DOI per line
python skills/research-citations/scripts/doi_to_bibtex.py \
  --input dois.txt --output research/memos/refs.bib
```

No API key needed. Works for any journal article with a DOI registered with CrossRef (virtually all journal articles published after ~2000).

---

### 3. Format and clean a `.bib` file

Sorts, deduplicates, and fixes common formatting errors in a `.bib` file.

**Via Claude:**
```
/research-citations clean and sort research/memos/refs.bib
```

**Direct script:**
```bash
python skills/research-citations/scripts/format_bibtex.py \
  research/memos/refs.bib \
  --deduplicate --sort year --descending \
  --output research/memos/refs_clean.bib
```

| Flag | What it does |
|------|-------------|
| `--deduplicate` | Remove entries with the same DOI or citation key |
| `--sort key\|year\|author\|title` | Sort entries |
| `--descending` | Reverse the sort order |
| `--no-fix` | Skip auto-fixing page ranges, DOI prefixes, author separators |

---

### Typical workflow

```bash
# 1. Broad search — find what's out there
python skills/research-citations/scripts/search_google_scholar.py \
  "protest policing state repression" --limit 15 --sort-by citations

# 2. Convert the DOIs of papers you want to keep
python skills/research-citations/scripts/doi_to_bibtex.py \
  10.1177/0735275120926213 \
  10.1177/0891243219853753 \
  --output research/memos/refs.bib

# 3. Clean the file
python skills/research-citations/scripts/format_bibtex.py \
  research/memos/refs.bib --deduplicate --sort year --descending \
  --output research/memos/refs_clean.bib
```

The lit search memos (`research/memos/lit_search_*.md`) already include BibTeX entries for verified works — run step 3 on those directly if you want to clean them.

---

## Skill anatomy

Every skill is a directory containing at minimum a `SKILL.md` file:

```
skills/
└── lit-search/
    └── SKILL.md        ← the full prompt + instructions Claude follows
```

Some skills also include scripts:

```
skills/
└── research-citations/
    ├── SKILL.md
    └── scripts/
        ├── search_google_scholar.py
        ├── doi_to_bibtex.py
        └── format_bibtex.py
```

To understand what a skill does, read its `SKILL.md`. The `## Steps` section is the exact procedure Claude follows. The `## Output Format` section shows the structure of what it produces.

To modify a skill's behaviour — change its prompts, add steps, adjust the output format — edit its `SKILL.md` and re-run `./install.sh`.

---

## Passing arguments

Every skill accepts natural-language arguments after the command name:

```
/lit-search algorithmic management and platform workers
/theory-memo research/design/design_v1.md
/research-design research/design/draft.md — focus on sampling strategy
```

If you pass a file path (anything containing `/` or ending in `.md`), the skill reads that file first and uses it as context. If you pass a topic or focus, the skill reads `CLAUDE.md` for project context and proceeds from there.

---

## Output conventions

Per `CLAUDE.md`:

| Output type | Saved to |
|-------------|---------|
| Memos (lit search, theory, hypotheses, etc.) | `research/memos/` |
| Design documents | `research/design/` |
| Critic reviews | `research/design/` |
| Analysis outputs | `analysis/` |
