---
name: question-sharpener
description: Sharpen a broad sociological topic into 3-5 tractable research questions, each with a theoretical mechanism and data requirements
argument-hint: "[broad topic or area of interest, e.g. 'social media and political polarization']"
allowed-tools: ["Read", "Grep", "Glob", "Write"]
---

# Question Sharpener

Transform a broad sociological topic or area of interest into a set of tractable, theoretically grounded research questions.

**Input:** `$ARGUMENTS` — either:
- A broad topic or area of interest (e.g., `social media and political polarization`), OR
- A path to an existing draft document (e.g., `research/design/draft.md`)

---

## Steps

1. **Determine the input source.**
   - If `$ARGUMENTS` looks like a file path (contains `/` or ends in `.md`), read that file and extract: any research question already present, theoretical commitments, data described, and stage of development. Use this as the primary context.
   - Otherwise, read `CLAUDE.md` if it exists for project context.
   - If neither is available, proceed from `$ARGUMENTS` alone as a topic statement.

2. **Analyse the topic.** Identify:
   - What is the core social phenomenon?
   - What is already known (and therefore not novel)?
   - What variation exists — across individuals, organisations, time, place?
   - What mechanisms might link the phenomenon to outcomes?

3. **Generate 3–5 candidate research questions.** Each must be:
   - **Answerable** — with observable evidence in principle
   - **Consequential** — it matters for theory, policy, or both
   - **Bounded** — tractable in scope for a dissertation chapter or article
   - **Novel** — not already settled in the literature

   Order them from most descriptive/correlational to most causal/mechanistic.

4. **For each question, specify:**
   - **Type** — Descriptive / Correlational / Causal / Mechanistic / Comparative
   - **Theoretical mechanism** — the social process linking X to Y; name the theorist(s) whose framework it draws on
   - **Unit of analysis** — individual, organisation, field, episode, dyad, etc.
   - **Data requirements** — what evidence would answer it? What data would need to exist or be collected?
   - **Key challenge** — the single biggest obstacle to answering it (access, measurement, identification, scope)

5. **Recommend one question** as the strongest candidate and explain why: theoretical novelty, feasibility, contribution to an existing debate.

6. **Read CLAUDE.md conventions** for output path (default: `research/memos/`). Save the output.

---

## Output Format

```markdown
# Research Question Development: [Topic]

**Date:** YYYY-MM-DD
**Starting point:** [Verbatim from $ARGUMENTS]

## Candidate Research Questions

### RQ1: [Question] — [Type]

**Mechanism:** [Social process linking X to Y — theory + theorist]
**Unit of analysis:** [Level]
**Data requirements:** [What would be needed]
**Key challenge:** [Main obstacle]

---

### RQ2: [Question] — [Type]
[...]

---

[Repeat for RQ3–RQ5]

---

## Recommended Starting Point

**RQ[N]** — [2–3 sentences: why this question is the strongest candidate given the theoretical landscape and feasibility]

## Next Step

Run `/lit-search` on the recommended question to map the existing literature before committing to a direction.
```

---

## Principles

- **Questions are not topics.** "Social media and polarization" is a topic. "Does exposure to cross-cutting content increase or decrease affective polarization among high-information voters?" is a question.
- **Mechanism before method.** Every candidate question should name the social process at work — not just the correlation of interest.
- **One question at a time.** Do not propose compound questions ("How does X affect Y, and what are the policy implications?"). Separate them.
- **Be honest about novelty.** If a question is probably already answered, say so and redirect.
