---
name: methods-tradeoffs
description: Generate a structured trade-off matrix for candidate research methods given the project's theoretical mechanism and identification requirements
argument-hint: "[optional: specific methods to compare, e.g. 'interviews vs survey vs vignette experiment']"
allowed-tools: ["Read", "Grep", "Glob", "Write"]
---

# Methods Tradeoffs

Generate a structured trade-off matrix for candidate research methods, evaluated against the project's theoretical mechanism and what would be required to test it credibly.

**Input:** `$ARGUMENTS` — either:
- An optional list of specific methods to compare (e.g., `interviews vs survey vs vignette experiment`), OR
- A path to an existing draft document (e.g., `research/design/draft.md`), OR
- Both combined (e.g., `research/design/draft.md — focus on interviews vs ethnography`)

---

## Steps

1. **Determine the input source.**
   - If `$ARGUMENTS` contains a file path (contains `/` or ends in `.md`), read that file and extract: the research question, stated mechanism, unit of analysis, method already chosen or under consideration, and data situation. Use this as the primary context.
   - Otherwise, read `CLAUDE.md` if it exists for the research question, mechanism, and data situation.
   - If `$ARGUMENTS` also names specific methods to compare, use those as the candidate set.

2. **Read any hypotheses or identification files** in `research/memos/` — these sharpen what the method must accomplish: what variation is needed, what confounds must be ruled out, whether mechanism-testing or reduced-form testing is the goal.

3. **Identify candidate methods.** If `$ARGUMENTS` specifies methods, use those. Otherwise generate 4–6 candidates appropriate to the mechanism. Consider:
   - **Qualitative:** in-depth interviews (mechanism tracing, meaning-making), ethnography (process, context), focus groups, archival/document analysis
   - **Quantitative:** large-N survey (prevalence, correlational), panel/longitudinal survey, administrative data analysis
   - **Experimental:** survey experiment/vignette (causal, attitude/belief), field experiment (causal, behavioural)
   - **Quasi-experimental:** difference-in-differences, regression discontinuity, instrumental variables (where relevant variation exists)
   - **Mixed methods:** sequential explanatory, concurrent triangulation

4. **Evaluate each method on five dimensions:**
   - **Theoretical fit** — how well does this method test the stated causal mechanism (not just associate X with Y)?
   - **Identification leverage** — what identification strategy does it enable, and how credible is the required assumption?
   - **Strengths** — what does it establish well for this question?
   - **Weaknesses** — what can it NOT establish?
   - **Resource requirements** — time, access, skills, cost (Low / Medium / High)

5. **Flag data constraints.** If CLAUDE.md or the data landscape file reports existing data or committed access, note which methods are foreclosed or facilitated.

6. **Write a recommendation (2–3 paragraphs):**
   - Given THIS mechanism: which method is best and why?
   - What is the strongest runner-up, and under what conditions would you switch to it?
   - If resources are limited, what is the minimum viable design that would still produce a defensible causal or interpretive claim?

7. **Save to `research/memos/methods_tradeoffs_YYYY-MM-DD.md`**.

---

## Output Format

```markdown
# Methods Tradeoffs: [Project Title]

**Date:** YYYY-MM-DD
**Research question:** [From CLAUDE.md]
**Primary mechanism:** [From CLAUDE.md]
**Identification goal:** [Causal / Interpretive / Descriptive — from hypotheses or identification file if available]

## Trade-off Matrix

| Method | Theory fit | Identification leverage | Strengths | Weaknesses | Resources |
|--------|-----------|------------------------|-----------|------------|-----------|
| [M1]   | ...       | ...                    | ...       | ...        | Low/Med/High |
| [M2]   | ...       | ...                    | ...       | ...        | ... |

## Data Constraints

[Methods foreclosed or enabled by existing data from CLAUDE.md / data landscape]

## Recommendation

**First choice:** [Method] — [Why it best fits this mechanism and identification goal]

**Runner-up:** [Method] — [When you'd switch to this and why]

**Minimum viable design:** [If time or access is constrained]

## Next Steps

- Run `/identification` for the chosen method to assess causal threats
- Run `/data-landscape` if data availability is uncertain
- Run `/research-design` to synthesise into a full design document
```

---

## Principles

- **Method follows mechanism.** The question is not "what is the best method" but "what design credibly tests whether this mechanism operates."
- **Identification leverage is a first-order criterion.** A method that produces rich description but no leverage on the causal question may be beautiful but not sufficient for a dissertation argument.
- **Be honest about resources.** A method requiring 40 interviews, IRB approval, and a year of fieldwork is not equivalent to a survey experiment for a second-year student.
- **Make a call.** "It depends" is not a recommendation. State a preference and explain when you'd change it.
