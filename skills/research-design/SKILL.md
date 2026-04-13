---
name: research-design
description: Synthesise project context, theoretical memos, hypotheses, and methods decisions into a full sociological research design document
argument-hint: "[optional: specific aspect to focus on, e.g. 'sampling strategy' or 'measurement']"
allowed-tools: ["Read", "Grep", "Glob", "Write"]
---

# Research Design

Synthesise the project's accumulated thinking — CLAUDE.md context, theory memos, hypotheses, identification assessment, methods decision — into a structured, peer-review-ready research design document.

This skill is the **synthesis step**. It can be run at the end of the full pipeline, or directly on an existing draft to structure, extend, and stress-test it.

**Input:** `$ARGUMENTS` — either:
- A path to an existing draft document (e.g., `research/design/draft.md`) — the skill will read it as the primary source, then supplement from any memos and CLAUDE.md, OR
- An optional focus area (e.g., `sampling strategy`, `measurement`), OR
- Omitted — in which case the skill builds the document from CLAUDE.md and any available memos

---

## Steps

1. **Determine the input source.**
   - If `$ARGUMENTS` contains a file path (contains `/` or ends in `.md`), read that file first as the primary source — extract everything already present: RQ, framework, hypotheses, design choices, data, analysis plan, limitations.
   - Also read `CLAUDE.md` if it exists, for any context not covered in the draft.
   - Then read any supporting memos from `research/memos/` if they exist:
     - `theory_memo_*.md` — framework, mechanisms, scope conditions
     - `hypotheses_*.md` — falsifiable propositions and disconfirmation conditions
     - `methods_tradeoffs_*.md` — method chosen and rationale
     - `identification_*.md` — causal threats and how the design addresses them
     - `data_landscape_*.md` — data sources and access
     - `lit_search_*.md` — positioning in the literature

   Use what exists. If a section cannot be sourced from either the draft or a memo, draft it from available context and flag it: `> ⚠️ NOTE: [section] is lightly developed — consider running /[skill] to deepen it.`

3. **If `$ARGUMENTS` specifies a focus**, produce only that section in full depth.

4. **Draft the full research design document** with these sections:

   - **Research question** — precise, operationalised statement; what observable outcomes would confirm or disconfirm it
   - **Theoretical framework** — key mechanisms; how each predicts observable outcomes; scope conditions; engagement with the main alternative framework
   - **Hypotheses** — numbered, falsifiable, each linked to a named mechanism; disconfirmation condition stated
   - **Study design** — overall approach, unit of analysis, level of analysis, rationale for method chosen
   - **Sampling strategy** — target population, sampling logic, target n, key variation of interest
   - **Measurement** — for each theoretical construct: how it becomes an observable variable; validity risks
   - **Identification strategy** — how the design addresses the main causal threats; the key assumption the design rests on
   - **Analysis plan** — method, model, controls, robustness checks
   - **Limitations** — what this design cannot establish; scope of the claims

5. **Check theory–design coherence.** Does each section connect back to a named mechanism from the theoretical framework? Flag any gap: `> ⚠️ GAP: [description]`

6. **Find the next version number** in `research/design/` and save.

---

## Output Format

```markdown
# Research Design: [Project Title]

**Date:** YYYY-MM-DD
**Version:** N
**Researcher:** [From CLAUDE.md]
**Stage:** [From CLAUDE.md]

---

## Research Question

[Operationalised question — what would confirm or disconfirm it?]

## Theoretical Framework

### Primary mechanism
[Mechanism → expected observable outcome; theorist(s) cited]

### Scope conditions
[When does this mechanism apply?]

### Key alternative framework
[What a competing framework would predict differently — and why the design can distinguish between them]

## Hypotheses

**H1:** [Statement]
- *Derived from:* [Mechanism + theorist]
- *Disconfirmation:* [What evidence would falsify this]

**H2:** [...]

## Study Design

**Approach:** [Ethnographic / survey / experimental / archival / mixed]
**Unit of analysis:** [Individual / organisation / event / dyad]
**Rationale:** [Why this approach for this mechanism]

## Sampling Strategy

**Population:** [Who / what]
**Sampling logic:** [Purposive / probability / snowball — and why]
**Target N:** [With reasoning]
**Key variation:** [What variation across cases the design needs to capture]

## Measurement

| Construct | Observable variable | Measure / instrument | Validity risk |
|-----------|--------------------|-----------------------|--------------|
| [C1]      | [Variable]         | [How measured]        | [Risk]       |

## Identification Strategy

**Main threats addressed:** [List from identification memo]
**Design response:** [How the design addresses them]
**Key assumption:** [The one assumption this design cannot survive without]

## Analysis Plan

[Method, model, controls, robustness checks]

## Limitations

[What this design cannot establish; scope of claims; what would need to change to extend the findings]
```

Saved to: `research/design/design_v{N}.md`

---

## Principles

- **Synthesis, not repetition.** This document should draw the threads together, not copy-paste from memos. Every section should reflect what was learned in the pipeline.
- **Theory-first.** Every design decision — sampling, measurement, analysis — must trace back to a named mechanism.
- **Gaps are features.** A design document that honestly identifies what it cannot establish is more credible than one that claims everything. Flag gaps rather than glossing them.
- **One question.** Do not try to answer multiple research questions in a single design document. If scope has expanded, write separate documents.
