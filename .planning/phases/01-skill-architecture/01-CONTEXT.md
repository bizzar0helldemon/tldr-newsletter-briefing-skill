# Phase 1: Skill Architecture - Context

**Gathered:** 2026-03-13
**Status:** Ready for planning

<domain>
## Phase Boundary

Design the composable SKILL.md structure, file scaffolding, primitive boundaries, and data contracts. This phase delivers the architecture — not the implementation of any primitive's logic. Research, summarize, and format primitives get their structure and contracts defined here; their actual behavior is built in later phases.

</domain>

<decisions>
## Implementation Decisions

### SKILL.md structure
- Inline summaries + @file references: SKILL.md contains brief summaries of each primitive's role with @file references to load full instructions
- Frontmatter includes name, description, tools list, and defined input parameters (topic as required, audience as optional with default)
- Body is purely execution instructions for Claude — no user-facing usage section (description field covers that)
- TLDR voice/style guidelines live in a shared reference file (e.g., skills/voice.md) that summarize.md and format.md both reference

### Primitive boundaries
- **Research → Summarize handoff:** Research outputs lightly narrated items — structured data with title, source URL, date, brief factual summary (2-3 sentences), and key facts. No editorial voice applied yet.
- **Summarize → Format handoff:** Summarize outputs individual TLDR items (headline, summary, detail bullets, TLDR line) each tagged with a category. Format handles grouping by category, ordering, and final document assembly.
- **Target volume:** 5-8 items per briefing — compact, focused, matching a single-topic newsletter section

### Claude's Discretion
- Whether URL ingestion lives in research.md or as a separate ingest.md primitive
- Exact YAML frontmatter field names and structure (beyond the decided fields)
- Internal organization of each primitive file
- How @file references are structured in the pipeline steps

</decisions>

<specifics>
## Specific Ideas

- Pipeline visualization in SKILL.md: Step 1 Research → Step 2 Summarize → Step 3 Format, each with a brief role summary and @file reference
- Shared voice.md keeps tone consistent across summarize and format without duplicating guidelines
- Research items include a factual summary (not just raw facts) to give summarize.md enough narrative context to work with

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope

</deferred>

---

*Phase: 01-skill-architecture*
*Context gathered: 2026-03-13*
