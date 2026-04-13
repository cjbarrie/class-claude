---
name: methods-critic
description: Adversarial peer review of a research design — validity threats, weak theoretical claims, hostile referee objections, and a more defensible alternative
argument-hint: "[path to design file, e.g. 'research/design/design_v1.md']"
allowed-tools: ["Read", "Grep", "Glob", "Agent"]
---

# Methods Critic

Run an adversarial peer review of a research design document using the `methods-critic` agent.

**Input:** `$ARGUMENTS` — path to a design file. If omitted, looks for the most recent file in `research/design/`.

---

## Steps

1. **Find the design file.** If `$ARGUMENTS` is a file path, use it. Otherwise use `Glob` to find the most recent file in `research/design/` and use that.

2. **Launch the `methods-critic` agent** with the design file path and its contents as context. The agent will produce a structured critique covering:
   - Three most serious threats to validity
   - The weakest theoretical claim
   - What a hostile subfield referee would argue
   - One more defensible alternative design
   - One thing the design does well

3. **Save the critique** to `research/design/critique_v{N}.md` (where N matches the version number of the design file reviewed, or 1 if unclear).

4. **Present the critique** to the user in full.
