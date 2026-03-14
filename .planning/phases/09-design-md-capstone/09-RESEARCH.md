# Phase 9: DESIGN.md Capstone - Research

**Researched:** 2026-03-14
**Domain:** Architectural Decision Records / Portfolio Documentation
**Confidence:** HIGH

## Summary

Phase 9 produces a single new file (DESIGN.md) and a one-line addition to README.md. The deliverable is a compact architectural rationale document that uses decision log format to explain WHY the skill architecture is shaped the way it is, then explicitly connects those decisions to TLDR's hiring needs. The 150-line cap is the primary constraint -- every line must earn its place.

The research domain is architectural decision records (ADRs), specifically the condensed "Context / Decision / Rationale / Consequences" format used by the MADR standard. The key challenge is NOT "what ADR format to use" -- it is fitting 4-5 meaningful decisions, a cross-boundary contract view, and TLDR hiring connections into 150 lines without the document feeling rushed or skeletal.

**Primary recommendation:** Use a condensed ADR format (Context + Decision + Consequences in 6-8 lines per entry) with a shared cross-boundary contract diagram, not the full MADR template. The 150-line budget requires ruthless economy.

## Standard Stack

This phase creates a markdown document. No libraries, no tools beyond a text editor.

| Asset | Purpose | Why Standard |
|-------|---------|--------------|
| MADR-style ADR format | Decision log structure | Industry-standard format recognized by hiring managers; adopted by AWS, Microsoft, GitHub |
| Mermaid-free ASCII diagrams | Cross-boundary contract view | Renders in any markdown viewer without tooling dependencies |

## Architecture Patterns

### DESIGN.md Structure (Fitted to 150-Line Budget)

Budget allocation (approximate):

```
Lines  Section
-----  -------
  3    Title + intro sentence
 10    Cross-boundary contract view (the diagram)
 70    4-5 architectural decisions (14 lines each avg)
 25    TLDR hiring connections (3 decisions mapped)
  5    Closing / pointer back to README
---
113    Total (37-line buffer for formatting)
```

### Pattern: Condensed ADR Entry

Each decision uses this compact format (no optional MADR sections):

```markdown
### Decision N: [Short Title]

**Context:** [2-3 sentences: what problem existed, what forces were at play]
**Decision:** [1 sentence: what we chose]
**Rationale:** [2-3 sentences: why this choice over alternatives]
**Consequences:** [1-2 sentences: what follows from this decision, both positive and any tradeoffs]
```

This gives ~8-12 lines per decision including the header and blank lines. At 5 decisions, that is 40-60 lines -- well within budget.

### Pattern: Cross-Boundary Contract View

The ARCHITECTURE.md research already contains the field-by-field mapping. DESIGN.md should include a condensed version showing the full pipeline:

```
ResearchItem[] --> TLDRItem[] --> BriefingDocument
(research.md)    (summarize.md)   (format.md)
```

Plus the field trace showing how data flows across boundaries. This is the "centralized contract reference" that individual primitives lack. Keep it to ~10 lines using ASCII table format.

### Pattern: Hiring-Need Connection Table

Rather than prose paragraphs connecting decisions to TLDR needs, use a compact table:

```markdown
| Decision | TLDR Hiring Need | How It Demonstrates |
|----------|-------------------|---------------------|
| Composable primitives | Composable skills | Each primitive works independently... |
```

This is scannable in seconds, which matches the "understand in 60 seconds" goal.

### Anti-Patterns to Avoid

- **Duplicating README content:** DESIGN.md answers WHY, not WHAT or HOW. If a sentence could appear in README, it does not belong in DESIGN.md.
- **Full MADR template:** The optional sections (Decision Drivers, Considered Options with Pros/Cons, Confirmation, More Information) would consume the 150-line budget on a single decision. Use the condensed format.
- **Contract table duplication:** Do NOT copy the full field tables from each primitive. Reference them (`see skills/research.md, Output Contract`) and show only the cross-boundary alignment view.
- **Hypothetical reuse claims:** Phase 8 already proved cross-domain reuse with evidence (developer-tools-briefing.md). DESIGN.md should reference this evidence, not speculate.

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| ADR format | Custom decision log structure | MADR-inspired condensed format | Recognizable to hiring managers; industry standard |
| Contract visualization | Complex diagrams | ASCII pipeline + field mapping | Renders everywhere; no tooling needed; under line budget |

## Common Pitfalls

### Pitfall 1: Exceeding the 150-Line Cap
**What goes wrong:** Author includes too many decisions or too much prose, blows past the budget, then has to awkwardly cut content.
**Why it happens:** Architectural rationale feels important and deserves detail. The impulse is to explain thoroughly.
**How to avoid:** Write the cross-boundary contract view and hiring connection table FIRST (these are fixed requirements). Count remaining lines. Fit decisions into what remains. 4-5 decisions max.
**Warning signs:** Draft exceeds 120 lines before the hiring connections section.

### Pitfall 2: DESIGN.md Becomes a Second README
**What goes wrong:** Document describes what the system does and how to use it, duplicating README.
**Why it happens:** "Context" sections naturally slide into system description.
**How to avoid:** Every Context section must describe a PROBLEM or TENSION, not a feature. "We needed X because Y" not "The system does X."
**Warning signs:** The word "features" appears. A non-technical user could understand the document. (DESIGN.md targets technical readers who want to understand systems thinking.)

### Pitfall 3: Weak TLDR Hiring Connections
**What goes wrong:** Connections feel forced or generic -- "composable primitives demonstrate composable skills" is circular.
**Why it happens:** Mapping is done as an afterthought rather than as a core design element.
**How to avoid:** Each connection must cite a SPECIFIC aspect of the decision and a SPECIFIC aspect of the hiring need. Example: "Reference-file primitives can be mixed into any skill without code changes -- this is the exact pattern TLDR needs for connecting AI to HubSpot, Slack, and Sponsy without building monolithic integrations."
**Warning signs:** Connections use the same words as the hiring need without adding specificity.

### Pitfall 4: Forgetting the README Pointer
**What goes wrong:** DESIGN.md exists but README doesn't link to it. Success criterion 4 fails.
**Why it happens:** Focus goes to the big document; one-line README edit is forgotten.
**How to avoid:** Plan the README edit as an explicit task, not an afterthought.

## Code Examples

### Example: Condensed ADR Entry (Verified Pattern)

```markdown
### Decision 1: Composable Primitives Over Monolithic Skill

**Context:** Claude Skills can be built as single large files or decomposed into
referenced primitives. A monolithic skill is simpler to write but harder to reuse,
test, and extend.
**Decision:** Decompose into three reference-file primitives (research, summarize,
format) orchestrated by a thin SKILL.md.
**Rationale:** Each primitive has a single responsibility and a defined contract.
New workflows compose existing primitives without modifying them -- the developer
tools briefing reused the AI-agents pipeline unchanged (see examples/).
**Consequences:** Adding a new workflow means writing a new orchestrator, not a new
skill. Tradeoff: readers must open multiple files to understand the full pipeline.
DESIGN.md and the contract view mitigate this.
```

(12 lines including header and blank lines)

### Example: Cross-Boundary Contract View

```markdown
## Data Flow Across Boundaries

research.md          summarize.md         format.md
Produces:            Consumes/Produces:   Consumes:
ResearchItem[]  -->  TLDRItem[]      -->  BriefingDocument

ResearchItem         TLDRItem             BriefingDocument
  title         -->    headline            (grouped by category)
  source_url    -->    source_url    -->   [Source](url) per item
  summary       -->    summary             summary paragraph
  key_facts     -->    details             bullet list
  date               + tldr               + TLDR line
                     + category       -->   H2 section headers
```

(12 lines -- shows cross-boundary alignment without duplicating full contract tables)

### Example: Hiring Connection Row

```markdown
| Composable primitives | Build composable skills for non-technical teammates | research.md produced a developer-tools briefing with zero primitive changes -- same pattern scales to sponsor research, Slack digests, team updates |
```

## Architectural Decisions to Document

Based on the existing codebase, these are the 4-5 decisions that best demonstrate systems thinking and connect to TLDR's needs:

1. **Composable primitives over monolithic skill** -- Directly maps to "composable skills" hiring need. Phase 8 cross-domain output is concrete evidence.

2. **Reference files over subagent spawning** -- Claude Skills can spawn subagents or reference instruction files. Reference files are simpler, more predictable, and composable by non-engineers. Maps to "non-technical enablement."

3. **Structured contracts between primitives** -- Named types (ResearchItem, TLDRItem) with required/optional markers. Maps to "cross-system reuse" -- contracts make primitives pluggable into any pipeline.

4. **Sequential pipeline over parallel execution** -- Research must complete before summarization; summarization before formatting. Simpler mental model, predictable output, easier debugging. Tradeoff: slower for large batches.

5. **Markdown-only output, no external dependencies** -- Portable, reviewable, version-controllable. Any team member can read and edit output. Maps to "non-technical enablement."

Decisions 1, 2, 3, and 5 have direct TLDR hiring connections. Decision 4 rounds out the systems-thinking narrative.

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| Long-form architecture docs | Condensed ADRs (MADR format) | 2021-2024 adoption wave | Documents stay current because they are small enough to maintain |
| Separate docs/ directory for ADRs | Single DESIGN.md for small projects | Current convention for portfolio/demo projects | Reduces navigation overhead for readers |
| Prose-heavy rationale | Table-driven decision logs | Emerging pattern | Scannable in seconds; matches hiring manager reading patterns |

## Open Questions

1. **How many decisions fit in 150 lines?**
   - What we know: 4-5 decisions at ~12 lines each = 48-60 lines. Contract view ~12 lines. Hiring table ~10 lines. Title/intro/closing ~8 lines. Total: ~78-90 lines. Comfortable margin.
   - What's unclear: Whether 4 or 5 decisions is optimal depends on execution.
   - Recommendation: Plan for 5, drop the weakest if line count is tight.

2. **Should DESIGN.md include the reuse demos from ARCHITECTURE.md research?**
   - What we know: ARCHITECTURE.md proposed 3 worked reuse examples (sponsor research, Slack digest, team update). Phase 8 already proved cross-domain reuse with a real output.
   - What's unclear: Whether reuse demos belong in DESIGN.md or are redundant given the examples/ evidence.
   - Recommendation: Reference the examples/ evidence in the hiring connections table. Do NOT include full worked reuse demos -- they would consume 30+ lines and duplicate what Phase 8 proved.

## Sources

### Primary (HIGH confidence)
- Direct analysis of all existing project files (SKILL.md, skills/*.md, README.md, examples/)
- Phase 6-8 summaries and verification reports (contract formalization, research enhancement, cross-domain validation)
- `.planning/research/ARCHITECTURE.md` -- v1.1 integration research with proposed DESIGN.md structure

### Secondary (MEDIUM confidence)
- [MADR official site](https://adr.github.io/madr/) -- Markdown ADR template format and conventions
- [Joel Parker Henderson ADR repository](https://github.com/joelparkerhenderson/architecture-decision-record) -- ADR examples and best practices
- [AWS Architecture Blog on ADRs](https://aws.amazon.com/blogs/architecture/master-architecture-decision-records-adrs-best-practices-for-effective-decision-making/) -- Enterprise ADR best practices
- [TechTarget ADR best practices](https://www.techtarget.com/searchapparchitecture/tip/4-best-practices-for-creating-architecture-decision-records) -- "Keep records pithy, assertive, on-topic, and factual"

## Metadata

**Confidence breakdown:**
- Standard format (condensed ADR): HIGH -- industry standard, multiple authoritative sources confirm
- Architecture decisions to document: HIGH -- derived directly from existing codebase analysis
- Line budget allocation: MEDIUM -- based on reasonable estimates, needs validation during execution
- Hiring connections: HIGH -- TLDR job posting requirements are explicitly stated in CLAUDE.md

**Research date:** 2026-03-14
**Valid until:** 2026-04-14 (stable -- ADR format is mature, project scope is fixed)
