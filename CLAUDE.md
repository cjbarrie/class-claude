# CLAUDE.md — Qualitative & Computational Methods: Claude Code Toolkit

**Instructor:** Christopher Barrie, NYU Sociology
**Course:** Qualitative & Computational Methods
**Purpose:** Class toolkit — research design pipeline for student projects

---

## What this is

This repository provides a set of skills (slash commands) for using Claude Code as a structured research design assistant. Students drop their draft proposals or design documents into `submissions/` and run the pipeline on their own work.

Each skill reads the submitted document and produces a structured memo saved to `research/memos/` or `research/design/`. Skills are designed to be run in sequence, each building on the previous step's output.

---

## Submissions

- Drop student work in `submissions/` — any format (`.pdf`, `.docx`, `.md`)
- Pass the file path directly to any skill: `/theory-memo submissions/my_proposal.pdf`
- `submissions/` is gitignored — student files never reach the remote repository
- All pipeline outputs (`research/memos/`, `research/design/`) are also gitignored

---

## Conventions

- Citations: ASA
- Save memos to: `research/memos/`
- Save design documents to: `research/design/`
- Save analysis outputs to: `analysis/`

---

## Research Design Pipeline

Each skill accepts a file path to an existing document. Run in order — each step produces a memo that the next step reads.

| Step | Command | What It Does | Output |
|------|---------|-------------|--------|
| 1 | `/question-sharpener [file or topic]` | Broad topic → 3–5 tractable research questions with mechanism + data requirements | `research/memos/questions_*.md` |
| 2 | `/lit-search [file or question]` | Map existing literature: debates, key works, empirical findings, gaps | `research/memos/lit_search_*.md` |
| 3 | `/theory-memo [file or framework]` | Scrutinise a framework: predictions, observable implications, vulnerabilities, alternatives | `research/memos/theory_memo_*.md` |
| 4 | `/hypotheses [file]` | Derive falsifiable hypotheses from mechanism; state disconfirmation conditions | `research/memos/hypotheses_v*.md` |
| 5 | `/methods-tradeoffs [file]` | Trade-off matrix for candidate methods evaluated against the mechanism | `research/memos/methods_tradeoffs_*.md` |
| 6 | `/identification [file]` | Causal threats, identification strategies, exploitable variation | `research/memos/identification_*.md` |
| 7 | `/data-landscape [file]` | Existing datasets and primary collection options | `research/memos/data_landscape_*.md` |
| 8 | `/research-design [file]` | Synthesise all memos into a full design document | `research/design/design_v*.md` |
| 9 | `/methods-critic [file]` | Adversarial peer review — validity threats, weak claims, referee objections | `research/design/critique_v*.md` |
