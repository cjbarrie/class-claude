---
name: hypotheses
description: Derive falsifiable hypotheses from a theoretical framework and research question, with observable predictions and adjudication criteria
argument-hint: "[optional: specific mechanism or sub-question to focus on]"
allowed-tools: ["Read", "Grep", "Glob", "Write"]
---

# Hypotheses

Derive falsifiable hypotheses from the project's theoretical framework and research question. Each hypothesis is linked to a named mechanism and includes an observable prediction and adjudication criteria.

**Input:** `$ARGUMENTS` — either:
- An optional focus on a specific mechanism or sub-question (e.g., `social atomisation mechanism only`), OR
- A path to an existing draft document (e.g., `research/design/draft.md`)

---

## Steps

1. **Determine the input source.**
   - If `$ARGUMENTS` looks like a file path (contains `/` or ends in `.md`), read that file and extract: the research question, stated mechanisms, theoretical framework, and any hypotheses already present (to build on rather than duplicate). Use this as the primary context.
   - Otherwise, read `CLAUDE.md` if it exists for the research question, mechanism, and framework.
   - If neither provides sufficient context (no mechanism can be identified), stop and tell the user what is needed.

2. **Check for a theory memo.** Look for recent files in `research/memos/` matching `theory_memo_*.md`. If one exists, read it — use the mechanisms and observable implications it identified as the basis for hypothesis derivation.

3. **Identify the theoretical mechanisms** to be translated into hypotheses. If `$ARGUMENTS` specifies a focus, use that mechanism. Otherwise, use all mechanisms stated in CLAUDE.md.

4. **For each mechanism, derive one or more hypotheses.** Each hypothesis must be:
   - **Falsifiable** — specify what evidence would disconfirm it
   - **Derived** — state which mechanism it follows from and why
   - **Precise** — specify the expected direction and, where possible, the expected magnitude or pattern

5. **For each hypothesis, specify:**
   - **H[N]:** the hypothesis statement (one sentence, active voice)
   - **Derived from:** the named mechanism and theorist
   - **Observable prediction:** what pattern in data would confirm it
   - **Disconfirmation condition:** what would count as evidence against it
   - **Confounds:** the most plausible alternative explanation for the same pattern

6. **Identify any competing/alternative hypotheses.** If the same data pattern could be predicted by a competing framework, state the null and alternative clearly — this becomes the design challenge.

7. **Note which hypotheses are testable given current data** (if data are described in CLAUDE.md) and which would require additional data collection.

8. **Save to `research/memos/hypotheses_v[N].md`** (or per CLAUDE.md conventions).

---

## Output Format

```markdown
# Hypotheses: [Project Title]

**Date:** YYYY-MM-DD
**Research question:** [From CLAUDE.md]
**Primary mechanism:** [From CLAUDE.md]

---

## H1: [Hypothesis statement]

**Derived from:** [Mechanism name — Theorist (Year)]

**Logic:** [2–3 sentences: why does this mechanism predict this outcome?]

**Observable prediction:** [Specific pattern expected in data — direction, unit, context]

**Disconfirmation condition:** [What would count as evidence against H1?]

**Main confound:** [Most plausible alternative explanation for the same pattern]

---

## H2: [Hypothesis statement]
[...]

---

## Competing Hypotheses

[If a competing framework predicts a different outcome for the same mechanism, state it here as an alternative hypothesis (H_alt) that the design must distinguish from H[N]]

---

## Testability Given Current Data

| Hypothesis | Testable with current data? | Notes |
|------------|----------------------------|-------|
| H1         | Yes / Partial / No         | ...   |
| H2         | ...                        | ...   |

## Next Steps

- Run `/methods-tradeoffs` to identify which design best tests H[N]
- Run `/identification` to assess causal threats to each hypothesis
```

---

## Principles

- **One mechanism, one hypothesis.** Do not write hypotheses that bundle multiple mechanisms. If you have three mechanisms, you need at least three hypotheses.
- **Falsifiability is non-negotiable.** A hypothesis that cannot be disconfirmed is a theoretical preference, not a scientific claim. If you cannot state the disconfirmation condition, the hypothesis is not ready.
- **Confounds are part of the hypothesis.** Every hypothesis implicitly competes with alternatives. Name the most dangerous one upfront — that's where the design work happens.
- **Precision over vagueness.** "X will be associated with Y" is weaker than "X will increase Y among [population] under [condition], with the effect attenuated in [scope condition]."
