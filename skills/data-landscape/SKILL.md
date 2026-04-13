---
name: data-landscape
description: Map existing datasets and data collection options for a research question — what exists, what fits, what would need to be gathered
argument-hint: "[optional: specific data type or country/region context, e.g. 'US labour market' or 'administrative data']"
allowed-tools: ["Read", "Grep", "Glob", "WebSearch", "Write"]
---

# Data Landscape

Map the data available for a research question: existing datasets, their coverage and limitations, and what data collection would be required if existing sources are insufficient.

**Input:** `$ARGUMENTS` — either:
- A path to an existing draft or design document (e.g., `research/design/draft.md`), OR
- An optional specification of data type or scope (e.g., `US labour market` or `administrative data`), OR
- Both combined (e.g., `research/design/draft.md — focus on administrative data options`)

---

## Steps

1. **Determine the input source.**
   - If `$ARGUMENTS` contains a file path (contains `/` or ends in `.md`), read that file and extract: the research question, primary mechanism, unit of analysis, population of interest, and any data already identified, collected, or ruled out. Use this as the primary context.
   - Otherwise, read `CLAUDE.md` for the research question, mechanism, population, and existing data situation.

2. **Read any hypotheses or identification file** in `research/memos/` if available — note what variables are required to test the hypotheses.

3. **Derive the data requirements.** From the research question and hypotheses, what must the data contain?
   - Key independent variable (or treatment)
   - Key dependent variable (or outcome)
   - Theoretical mediators or moderators (if testing mechanism)
   - Controls needed for identification
   - Unit of analysis and required sample size
   - Temporal and geographic scope

4. **Survey existing data sources.** Search systematically. For sociology, prioritise:

   **Survey and panel data:**
   - General Social Survey (GSS) — US, annual/biennial, broad attitudinal and behavioural measures
   - American National Election Studies (ANES)
   - Panel Study of Income Dynamics (PSID) — US longitudinal
   - Current Population Survey (CPS) — US labour market
   - European Social Survey (ESS), ISSP, Eurobarometer
   - Understanding Society / British Household Panel Survey (UK)
   - World Values Survey / Afrobarometer / Latinobarometer

   **Administrative and linked data:**
   - Social Security Administration, IRS, CMS (US, restricted access)
   - Census microdata (IPUMS — harmonised cross-national census)
   - Vital statistics, court records, educational records (access varies)

   **Text and trace data:**
   - Social media archives (Twitter/X Academic API, pushshift Reddit)
   - Newspaper archives (ProQuest, LexisNexis, Newspaper Archive)
   - Congressional Record, legal databases
   - Organizational documents, annual reports

   **Qualitative and ethnographic:**
   - Qualitative Data Repository (QDR)
   - UK Data Service — qualitative holdings
   - Inter-university Consortium for Political and Social Research (ICPSR)

   **Other:**
   - Any sources specific to the substantive domain (e.g., court records for legal sociology, hospital data for health sociology, union records for labour sociology)

5. **For each relevant source, assess:**
   - **Coverage** — does it contain the key variables? The right population? The right time period?
   - **Access** — publicly available, restricted, or requiring application?
   - **Fit with identification strategy** — does it have the variation needed to test the hypothesis credibly?
   - **Limitations** — what it cannot capture (self-report bias, administrative definition, selection into data)

6. **Identify gaps.** If no existing source adequately covers the key variables or population, specify what primary data collection would be needed: survey, interviews, ethnography, archival work, web scraping, etc.

7. **Save to `research/memos/data_landscape_YYYY-MM-DD.md`**.

---

## Output Format

```markdown
# Data Landscape: [Project Title]

**Date:** YYYY-MM-DD
**Research question:** [From CLAUDE.md]
**Unit of analysis:** [Individual / organisation / field / episode / etc.]
**Key variables needed:** [List: DV, IV, mediators, controls]

## Existing Data Sources

### [Dataset Name]
- **What it contains:** [Relevant variables and measures]
- **Coverage:** [Population, geography, time period]
- **Access:** [Open / Restricted / Application required — link if possible]
- **Fit:** [High / Moderate / Low — explain why]
- **Key limitation:** [What it cannot capture for this project]

[Repeat for all relevant sources — typically 4–8]

## Best Available Option

**[Dataset name]** — [2–3 sentences: why this is the strongest existing option for this question, and what it cannot do]

## Data Gaps

[What the existing landscape cannot provide: missing variables, populations, temporal scope, or identification variation]

## Primary Collection Options (if needed)

| Method | What it would capture | Resources required | Fit with identification |
|--------|-----------------------|-------------------|------------------------|
| [Survey / Interviews / Ethnography / Web scraping / Archival] | ... | Time / cost / access | ... |

## Recommendation

**If using existing data:** [Which source, for what, with what limitations to acknowledge]

**If primary collection is needed:** [Which method, why, and what design it enables]
```

---

## Principles

- **Data requirements follow hypotheses.** Do not search for interesting datasets and then reverse-engineer a question. Start from the variables the hypotheses require.
- **Access is a real constraint.** A dataset requiring three years of administrative approvals is not available for a dissertation that needs to be defended next year. Be realistic.
- **Fit with identification matters.** A dataset with the right variables but no usable variation for identification is less useful than a smaller dataset with the right structure.
- **Name the limitations.** Every dataset has them. A researcher who understands the limitations of their data is more credible than one who does not.
