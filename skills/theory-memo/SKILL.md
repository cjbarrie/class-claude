---
name: theory-memo
description: Scrutinise a theoretical framework — what it predicts, its observable implications, where it is vulnerable, and what alternatives exist
argument-hint: "[framework name and/or research context, e.g. 'Collins interaction ritual chains — studying BLM protests']"
allowed-tools: ["Read", "Grep", "Glob", "WebSearch", "Write"]
---

# Theory Memo

Produce a structured theoretical memo scrutinising a framework: what it predicts, its observable implications, where it is intellectually vulnerable, and what competing frameworks would say.

**Input:** `$ARGUMENTS` — either:
- A theoretical framework name and optional context (e.g., `Collins interaction ritual chains — studying BLM protests`), OR
- A path to an existing draft document (e.g., `research/design/draft.md`)

---

## Steps

1. **Determine the input source.**
   - If `$ARGUMENTS` looks like a file path (contains `/` or ends in `.md`), read that file and extract: the theoretical frameworks named, the research question, the stated mechanism, and any theoretical commitments already expressed. Use this as the primary context.
   - Otherwise, read `CLAUDE.md` if it exists for the research question and stated frameworks.
   - If neither is available, proceed from the framework named in `$ARGUMENTS` alone.

2. **Identify the framework(s)** from `$ARGUMENTS`. If the researcher names a specific theorist or tradition, anchor on that. If they name a phenomenon, identify the two or three most relevant frameworks in the sociological literature.

3. **Reconstruct the core argument.** For the primary framework:
   - What is the central explanatory claim?
   - What are the key mechanisms (the social processes through which causes produce effects)?
   - What are the scope conditions — what contexts, populations, or situations does it apply to?

4. **Derive observable implications.** Given the mechanism: what would we expect to observe in the social world if the theory is correct? Be specific — name the unit of analysis, the expected pattern, and the data that would show it.

5. **Identify theoretical vulnerabilities.** Where is the framework weakest?
   - What assumptions does it require that are empirically contested?
   - What has been the main line of critique from within the subfield?
   - What populations or contexts has it been shown to fit poorly?
   - What does the theory leave unexplained?

6. **Survey competing frameworks.** Name 2–3 alternative frameworks that would explain the same phenomenon differently. For each, state: what it predicts differently, and what empirical evidence would distinguish between the frameworks.

7. **Assess fit with the researcher's question.** Given the RQ in CLAUDE.md (if present): does this framework provide adequate analytical purchase? Is it the most appropriate framework available, or would an alternative serve better?

8. **Save to `research/memos/theory_memo_[framework].md`** (or per CLAUDE.md conventions).

---

## Output Format

```markdown
# Theory Memo: [Framework Name]

**Date:** YYYY-MM-DD
**Framework:** [Full name + key theorists]
**Research context:** [From CLAUDE.md or $ARGUMENTS]

## Core Argument

[2–3 paragraphs: the framework's central explanatory claim and the mechanisms it posits]

## Scope Conditions

[When does this theory apply? What does it require to hold?]

## Observable Implications

| Mechanism | Expected observable pattern | Data that would show it |
|-----------|----------------------------|------------------------|
| [M1]      | [What we'd see]            | [Type of evidence]     |
| [M2]      | ...                        | ...                    |

## Theoretical Vulnerabilities

1. **[Vulnerability 1]** — [explanation; cite the critic if possible]
2. **[Vulnerability 2]**
3. **[Vulnerability 3]**

## Competing Frameworks

### [Alternative 1: Author/tradition]
- **Core claim:** [What it argues instead]
- **Key difference from [primary framework]:** [Where they diverge]
- **Empirical differentiator:** [What evidence would distinguish between them]

### [Alternative 2]
[...]

## Assessment for This Project

[1–2 paragraphs: does this framework provide adequate analytical purchase for the research question? What are the trade-offs in choosing it over alternatives? What would a committed critic say?]

## Next Steps

- If using this framework: run `/hypotheses` to derive falsifiable propositions
- If uncertain between frameworks: run `/methods-tradeoffs` to see which design best distinguishes between them
```

---

## Principles

- **Mechanisms, not labels.** "I'm using Bourdieu" is not a theoretical claim. "Bourdieu's field theory predicts that agents with high cultural capital will adopt strategies of distinction when the field is contested" is.
- **Scope conditions are falsifiable claims.** Every theory applies somewhere and not elsewhere. State those boundaries — they are part of the theory, not a limitation.
- **Vulnerabilities strengthen the work.** Identifying where a framework is weak is not a reason to abandon it — it is the foundation of a contribution. A dissertation that knows its framework's limits is more credible than one that ignores them.
- **Competing frameworks are not wrong.** They explain something real. The question is whether they explain the same thing, or something adjacent.
