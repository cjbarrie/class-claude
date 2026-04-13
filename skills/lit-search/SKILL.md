---
name: lit-search
description: Sociological literature search — maps key works, theoretical debates, empirical findings, and gaps for a research question or topic
argument-hint: "[research question, topic, or theoretical framework to map]"
allowed-tools: ["Read", "Grep", "Glob", "WebSearch", "WebFetch", "Write"]
---

# Literature Search

Map the sociological literature on a research question or topic: key works, theoretical debates, empirical findings, and open gaps. Oriented toward sociology journals and sociological theory.

**Input:** `$ARGUMENTS` — either:
- A research question, topic, or theoretical framework stated directly, OR
- A path to an existing draft document (e.g., `research/design/draft.md`)

---

## Steps

1. **Determine the input source.**
   - If `$ARGUMENTS` looks like a file path (contains `/` or ends in `.md`), read that file and extract: the research question, theoretical framework, and any literature already cited or referenced. Use this as the primary context.
   - Otherwise, read `CLAUDE.md` if it exists for citation style and any frameworks noted.
   - If neither is available, proceed from `$ARGUMENTS` alone as the search topic.

2. **Search the literature.** Use `WebSearch` to identify relevant work. Prioritise:
   - **Sociology journals:** *American Sociological Review*, *American Journal of Sociology*, *Social Forces*, *Sociological Theory*, *Theory and Society*, *Qualitative Sociology*, *Social Problems*, *Mobilization*, *Work and Occupations*, *Gender & Society*
   - **Adjacent fields when relevant:** *Social Science Research*, *Annual Review of Sociology* (for review articles), *Politics & Society*, *Economy and Society*
   - Look for: seminal theoretical pieces, recent empirical work (last 5–10 years), and review articles that map the terrain

3. **Organise findings into four thematic categories:**

   **Theoretical landscape** — what are the main frameworks used to explain this phenomenon? What are the key theoretical debates (not just positions, but the stakes of the disagreement)?

   **Empirical findings** — what do studies show? Note variation in findings across contexts, methods, populations. Do not list findings without noting the method used to obtain them.

   **Methodological repertoire** — what methods dominate this literature? What's rare? What methods have been used to establish causality (if any)?

   **Gaps and silences** — what populations, mechanisms, contexts, or questions are underexplored? What debates remain unsettled?

4. **Flag citation reliability.** Mark any paper you cannot verify with `[UNVERIFIED — check before citing]`. Do NOT fabricate authors, titles, journals, or years.

5. **Position the researcher's question** relative to the literature: where does it sit? Which existing debate does it enter? What gap does it potentially fill?

6. **Save to `research/memos/lit_search_[topic].md`** (or per CLAUDE.md conventions).

---

## Output Format

```markdown
# Literature Search: [Topic / RQ]

**Date:** YYYY-MM-DD
**Query:** [From $ARGUMENTS]
**Citation style:** [From CLAUDE.md, or ASA default]

## State of the Field

[2–3 paragraphs: what do we know, what are the live debates, what is contested?]

## Key Works

### [Author (Year)] — [Short title]
- **Contribution:** [What it argues or establishes]
- **Method:** [How — theoretical, ethnographic, survey, archival, computational, etc.]
- **Relevance:** [Why it matters for this project]

[10–15 entries, ordered by relevance, not date]

## Theoretical Landscape

[Grouped discussion of frameworks: what each predicts, where they agree, where they conflict]

## Empirical Findings

[What the evidence shows — note method used and scope of each finding]

## Methodological Repertoire

[What methods dominate? What's missing? Has causality been established?]

## Gaps and Silences

1. [Gap 1 — population, mechanism, context, or question not addressed]
2. [Gap 2]
3. [Gap 3]

## Where Your Question Sits

[1–2 paragraphs: which debate does this question enter? What gap does it address? What existing work is most directly relevant?]

## BibTeX Entries

```bibtex
@article{...}
```

(Mark any entry [UNVERIFIED] if details could not be confirmed.)
```

---

## Principles

- **Debates, not lists.** The goal is to understand the intellectual landscape, not to enumerate papers. Every section should name the stakes of the disagreement, not just the positions.
- **Method matters.** An ethnographic finding and a survey finding about the same phenomenon are not interchangeable. Note how each claim was established.
- **Gaps are arguable claims.** "Nobody has studied X" is a claim that needs defending. Show that you searched.
- **Do not fabricate.** If a paper cannot be verified, flag it. A sociology literature review with invented citations is worse than a short one.
- **Sociology-first.** When a finding exists in both a sociological and non-sociological source, prefer the sociological one for framing — but note where insights come from adjacent fields.
