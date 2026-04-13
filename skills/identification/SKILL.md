---
name: identification
description: Assess causal identification for a research design — threats, strategies, exploitable variation, and design recommendations
argument-hint: "[optional: specific design or hypothesis to assess, defaults to CLAUDE.md context]"
allowed-tools: ["Read", "Grep", "Glob", "Write"]
---

# Identification

Assess the causal identification challenges for a research design and recommend strategies to address them. This skill asks: given this theoretical mechanism, what design would credibly establish that X causes Y — rather than merely correlating with it?

**Input:** `$ARGUMENTS` — either:
- A path to an existing draft or design document (e.g., `research/design/draft.md`) — **recommended**, OR
- Omitted, in which case the skill reads CLAUDE.md and any hypotheses files in `research/memos/`

---

## Steps

1. **Determine the input source.**
   - If `$ARGUMENTS` looks like a file path (contains `/` or ends in `.md`), read that file as the primary source — extract the research question, stated mechanism, method chosen, data described, and any identification discussion already present.
   - Otherwise, read `CLAUDE.md` for the research question, mechanism, and data situation.

2. **Read any hypotheses file** (`research/memos/hypotheses_*.md`) if available — these sharpen the causal claims to be assessed.

4. **Clarify the causal claim.** State precisely: what is being claimed to cause what, for whom, under what conditions? A poorly specified causal claim cannot be meaningfully assessed.

5. **Identify the main identification threats** relevant to this design. Consider:

   - **Selection bias** — are units that receive X systematically different from those that don't, in ways that also affect Y?
   - **Confounding / omitted variables** — are there unobserved factors that cause both X and Y?
   - **Reverse causation** — could Y (or anticipation of Y) cause X?
   - **Measurement error** — is X or Y mismeasured in ways that bias the estimate?
   - **Spillovers / SUTVA violations** — could treatment of one unit affect outcomes of others?
   - **Scope / generalisability** — even if causal within this sample, to what population does the finding apply?
   - **Mechanism vs. reduced form** — does the design test the mechanism, or only the X→Y relationship?

   Rate each threat: **Severe / Moderate / Minor / Not applicable** for this design.

6. **Survey identification strategies** that could address the main threats. For each:
   - Name the strategy (e.g., difference-in-differences, instrumental variables, regression discontinuity, matching, panel fixed effects, natural experiment, process tracing)
   - State what assumption it requires
   - State whether the assumption is plausible given this study's context and data
   - Note whether the required data or variation exists or would need to be collected

7. **Assess exploitable variation.** Given the topic and context:
   - Is there a natural experiment, policy shock, or discontinuity that could identify the effect?
   - Is there instrumental variation — something that affects X but is plausibly unrelated to Y except through X?
   - Is there panel or longitudinal structure that allows within-unit comparisons?
   - Are there comparison cases or counterfactual groups available?

8. **For interpretive/qualitative designs**, reframe the identification question as: what alternative explanations could account for the observed patterns, and what design features would rule them out? (This is not less rigorous — it is differently rigorous.)

9. **Recommend a design approach.** Given the threats and available strategies, what is the most defensible design given the researcher's resources and access?

10. **Save to `research/memos/identification_YYYY-MM-DD.md`**.

---

## Output Format

```markdown
# Identification Assessment: [Project Title]

**Date:** YYYY-MM-DD
**Causal claim under assessment:** [X causes Y, for whom, under what conditions]

## Identification Threats

| Threat | Severity | Why it applies here |
|--------|----------|---------------------|
| Selection bias | Severe / Moderate / Minor / N/A | ... |
| Confounding | ... | ... |
| Reverse causation | ... | ... |
| Measurement error | ... | ... |
| Spillovers | ... | ... |
| Scope / generalisability | ... | ... |
| Mechanism vs. reduced form | ... | ... |

## Identification Strategies

### [Strategy 1]
- **Assumption required:** [What must hold]
- **Plausibility here:** [Why it is or isn't credible in this context]
- **Data/variation required:** [What you'd need]

### [Strategy 2]
[...]

## Exploitable Variation

[Is there a natural experiment, discontinuity, instrument, or panel structure available? Describe specifically.]

## Qualitative Identification (if applicable)

[What alternative explanations must be ruled out? What design features — case selection, within-case evidence, process tracing — would address them?]

## Recommendation

**Most defensible design:** [Specific recommendation given this mechanism, these threats, and these resources]

**Key assumption this design rests on:** [The one assumption that, if violated, would undermine the conclusion]

**What would strengthen it:** [One additional design element or robustness check that would make the causal claim more credible]
```

---

## Principles

- **Identification is a design problem, not a statistical one.** You cannot fix selection bias with a fancier estimator. The question is always: what variation in the data is plausibly exogenous to Y?
- **Qualitative designs have identification challenges too.** Process tracing, case comparison, and within-case evidence are identification strategies — not retreats from causal inference.
- **Scope is underrated.** Most sociological findings are highly context-specific. Stating this clearly is not a weakness — it's theoretical precision.
- **The key assumption matters more than the method.** DiD requires parallel trends; IV requires exclusion restriction; RD requires continuity. Name the one assumption your preferred design cannot survive without.
