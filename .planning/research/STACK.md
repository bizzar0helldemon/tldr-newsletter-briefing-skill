# Stack Research: v1.1 Additions

**Domain:** Claude Code SKILL.md -- Newsletter Briefing Automation (v1.1 enhancements)
**Researched:** 2026-03-13
**Confidence:** HIGH

## Key Insight: v1.1 Adds Zero New Dependencies

v1.1 is entirely about **documentation depth and prompt architecture improvements** within the existing SKILL.md framework. There are no new tools, no new libraries, no new runtime capabilities. The "stack" for v1.1 is better-structured markdown, sharper prompt instructions, and new documentation files. Every v1.1 feature is implemented by editing existing `.md` files or creating new `.md` files.

This is the correct outcome for a portfolio piece demonstrating composable skill design. Adding external dependencies would undermine the thesis that Claude's native capabilities are sufficient for powerful workflows.

---

## Recommended Stack Additions

### New Files (Documentation)

| File | Purpose | Why Needed |
|------|---------|------------|
| `DESIGN.md` | Architectural rationale and composability philosophy | Separates "how to use" (README) from "why it's built this way" (DESIGN.md). Gives evaluators depth without cluttering the entry point. Follows ADR best practices -- decisions with context, alternatives considered, and consequences. |

### Modified Files (Prompt Architecture)

| File | Change | Purpose |
|------|--------|---------|
| `skills/research.md` | Enhanced multi-query strategy, stronger dedup instructions | Multi-query improves recall; dedup prevents same-story duplicates from different outlets |
| `skills/summarize.md` | No changes needed for v1.1 | Already has input/output contracts and voice calibration |
| `skills/format.md` | No changes needed for v1.1 | Already has input/output contract and rendering logic |
| `SKILL.md` | Add cross-domain reuse commentary, reference DESIGN.md | Makes composability explicit without changing the pipeline |
| `README.md` | Link to DESIGN.md, add cross-domain examples section | Hiring manager sees composability immediately |

### No New Tools Required

| Capability Needed | Existing Tool | Why Sufficient |
|-------------------|---------------|----------------|
| Multi-query search | WebSearch (built-in) | Already supports multiple calls. v1.1 just adds more query variations in the prompt instructions. |
| Story deduplication | Claude's reasoning (inline) | LLM-native semantic comparison. Prompt instructions guide Claude to group by underlying event, not by URL. No vector DB or embedding model needed at this scale (5-12 items). |
| Data contract documentation | Markdown tables | Already partially in place. v1.1 formalizes with explicit field types, required/optional markers, and cross-references between primitives. |
| Cross-domain reuse demos | Prose + examples in DESIGN.md | Narrative examples showing how each primitive applies outside newsletters. No code needed. |

---

## Feature-Specific Stack Decisions

### 1. Data Contracts

**Approach:** Formalized markdown tables in each primitive file.

The existing primitives already have input/output contract sections with markdown tables. v1.1 tightens these by:
- Adding explicit `required` vs `optional` markers on every field
- Adding `type` constraints (string, list of strings, ISO date string)
- Cross-referencing: research.md output contract states "consumed by summarize.md input contract"
- Adding a "Contract Violations" section: what happens when a field is missing or malformed

**Why not JSON Schema or formal type systems:** This is prompt architecture, not software. Claude reads markdown, not JSON Schema. Formal schemas would be dead weight -- impressive-looking but non-functional in a SKILL.md context. Markdown tables are what Claude actually parses and follows.

**Confidence:** HIGH -- existing contract tables already work. This is an incremental improvement.

### 2. Cross-Domain Reuse Demonstrations

**Approach:** Narrative examples in DESIGN.md, not runnable code.

Each primitive gets 2-3 concrete scenarios showing reuse outside newsletters:
- **Research primitive:** competitive analysis, due diligence briefing, technology landscape scan
- **Summarize primitive:** meeting notes digestion, support ticket summarization, changelog summarization
- **Format primitive:** weekly report assembly, multi-source briefing compilation

**Why narrative, not separate skills:** Building 6-9 additional skill files would dilute quality and bloat the repo. The portfolio value is in demonstrating that the builder *thinks* in composable terms -- showing the reuse *potential* with concrete scenarios is more convincing than half-built alternative skills.

**Confidence:** HIGH -- this is a documentation/communication task, not a technical one.

### 3. Story Deduplication Enhancement

**Approach:** Enhanced prompt instructions in research.md Step 5.

The current research.md already has a dedup step (Step 5: "Group items by the underlying event or announcement they cover"). v1.1 strengthens this with:

- **Semantic grouping criteria:** Same company + same action = same story (even if headlines differ). Same technology + same release = same story. Same funding round from different outlets = same story.
- **Signal words for overlap detection:** When two items share 2+ of: same company name, same product name, same dollar amount, same date -- they are likely the same story.
- **Preference cascade:** Primary source > most complete > most recent (already exists, but v1.1 makes the criteria more explicit and actionable).

**Why not embeddings or vector similarity:** At the scale of 8-12 candidate items, Claude's native reasoning is more than sufficient for semantic dedup. Embedding-based approaches (MinHash, cosine similarity) are designed for thousands-to-millions of items. They would add complexity without benefit at this scale and would require external tools that break the SKILL.md portability.

**Confidence:** HIGH -- prompt-based dedup at small scale is a well-understood pattern. The current instructions already work; v1.1 makes them more explicit.

### 4. Multi-Query Search Strategy

**Approach:** Expand from 3 queries to 5 query variations in research.md Step 1.

Current queries (3):
1. Broad recent coverage: `"{topic} latest news {month} {year}"`
2. Audience-targeted: `"{topic} for {audience} {year}"`
3. Event/launch focused: `"{topic} announced released launched {year}"`

v1.1 additions (2 more):
4. **Technical depth angle:** `"{topic} technical deep dive analysis {year}"` -- catches technical blog posts and analyses that news queries miss
5. **Community/reaction angle:** `"{topic} developer reaction community discussion {year}"` -- catches HN discussions, Reddit threads, dev.to posts with practitioner perspectives

**Why 5 queries, not more:** Each WebSearch call consumes time and tokens. The research primitive targets 5-8 final items from 8-12 candidates. 5 queries with ~10 results each gives ~50 raw candidates -- more than enough for dedup and filtering to produce 8-12 quality candidates. Diminishing returns set in quickly beyond 5 queries.

**Why these specific angles:** Multi-query retrieval research (RAG-Fusion pattern, MQRF-RAG framework) shows that query diversity -- not query volume -- drives recall improvement. The 5 queries cover: news (broad), audience relevance (targeted), announcements (event), depth (technical), and sentiment (community). These are orthogonal angles that maximize coverage.

**Confidence:** HIGH -- the existing 3-query pattern works. Adding 2 more orthogonal angles is a low-risk improvement.

### 5. DESIGN.md

**Approach:** Single document combining architectural rationale with lightweight ADRs.

Structure:
- **Philosophy section:** Why composable primitives, why this decomposition, why markdown-native
- **Architecture decisions (ADR-style):** 4-5 key decisions with Context, Decision, Consequences format (simplified MADR)
- **Cross-domain reuse section:** Concrete scenarios per primitive (see item 2 above)
- **TLDR hiring connection:** Explicit mapping from design choices to job posting requirements

**Why not separate ADR files:** A portfolio piece needs to be scannable. One DESIGN.md that a hiring manager can read top-to-bottom is more effective than a `docs/decisions/` directory with 5 separate files. The ADR format (Context/Decision/Consequences) is still used internally, just housed in one document.

**Template:** Simplified MADR (Markdown Architectural Decision Records) format for the decision sections. Full MADR is overkill -- the Status/Deciders/Consulted fields don't apply to a solo portfolio project. Keep: Context, Decision, Rationale, Consequences.

**Confidence:** HIGH -- DESIGN.md is pure documentation. The MADR format is well-established.

---

## What NOT to Add

| Temptation | Why Resist | What to Do Instead |
|------------|-----------|-------------------|
| JSON Schema for data contracts | Non-functional in SKILL.md context. Claude reads markdown, not JSON Schema. Would look overengineered. | Tighten existing markdown tables with types and required/optional markers |
| Vector embeddings for dedup | Massively overengineered for 8-12 items. Requires external tools. Breaks portability. | Enhance prompt instructions with explicit semantic grouping criteria |
| Separate skill files for each reuse demo | Dilutes quality, bloats repo, most would be untested stubs | Narrative examples in DESIGN.md showing reuse potential |
| Formal API documentation (OpenAPI/Swagger) | This is not an API. It is a prompt architecture. Formal API docs would confuse the evaluation. | Clear markdown contract tables in each primitive file |
| Testing framework | No runtime to test. Skills are evaluated by running them, not by unit tests. | Example output in `examples/` serves as the "test suite" |
| Mermaid diagrams or architecture images | Adds rendering dependencies. Not all markdown viewers support Mermaid. ASCII or prose descriptions are universally readable. | Text-based architecture descriptions in DESIGN.md |
| MCP server integration code | Out of scope for demo. Job posting wants to see that you *understand* the interface, not that you built a toy integration. | Document MCP integration points in DESIGN.md as "production extension" |

---

## Stack Patterns by Feature

**For data contracts:**
- Use markdown tables with columns: Field, Type, Required, Description
- Add cross-references between producer and consumer primitives
- Add "Contract Violations" guidance (what Claude should do when data is incomplete)

**For cross-domain reuse:**
- Use narrative scenarios, not runnable code
- 2-3 concrete scenarios per primitive, each with: domain, input example, output sketch
- Place in DESIGN.md under a dedicated "Reuse Potential" section

**For deduplication:**
- Enhance existing Step 5 in research.md with explicit semantic matching criteria
- Add signal-word heuristics (shared company + shared action = same story)
- Keep the preference cascade (primary source > completeness > recency)

**For multi-query search:**
- Add 2 new query templates to Step 1 in research.md
- Query angles should be orthogonal (news, audience, events, technical, community)
- Cap at 5 queries to balance recall with token/time cost

**For DESIGN.md:**
- Simplified MADR format for architectural decisions
- Philosophy section first, then decisions, then reuse, then hiring connection
- Keep under 300 lines -- scannable is more important than exhaustive

---

## Version Compatibility

No changes from v1.0. All v1.1 features use the same Claude Code capabilities:

| Component | Required Version | Notes |
|-----------|-----------------|-------|
| Claude Code SKILL.md | Agent Skills 2.0+ | No new frontmatter fields needed |
| WebSearch | web_search_20260209 | Same tool, more calls (5 vs 3 per invocation) |
| WebFetch | Current | No changes |
| Read/Write | Current | No changes |

---

## Sources

- [Skill Authoring Best Practices](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices) -- progressive disclosure, conciseness guidance (HIGH confidence)
- [MADR - Markdown Architectural Decision Records](https://adr.github.io/madr/) -- ADR format for DESIGN.md structure (HIGH confidence)
- [ADR Best Practices - TechTarget](https://www.techtarget.com/searchapparchitecture/tip/4-best-practices-for-creating-architecture-decision-records) -- decision documentation patterns (MEDIUM confidence)
- [Duplicate Detection with GenAI - Medium](https://medium.com/data-science/duplicate-detection-with-genai-ba2b4f7845e7) -- LLM-based dedup patterns, confirms prompt-based approach viable (MEDIUM confidence)
- [RAG Multi-Query Rewrite Strategy - ACM](https://dl.acm.org/doi/10.1145/3728199.3728221) -- multi-query rewriting improves retrieval diversity and recall (MEDIUM confidence)
- [Reusable AI Agent Skills - DEV Community](https://dev.to/dmgjdagooc/the-rise-of-reusable-ai-agent-skills-how-skillssh-and-anthropic-are-changing-the-way-we-build-242d) -- cross-domain skill reuse patterns in 2026 ecosystem (MEDIUM confidence)
- [Composable Skills: Fabric-Claude Bridge - Medium](https://medium.com/@spitoglou/from-pattern-library-to-composable-skills-building-an-intelligent-fabric-claude-bridge-ffd4a52f7e04) -- consolidating patterns into composite skills (LOW confidence -- single community source)

---
*Stack research for: TLDR Newsletter Briefing Skill v1.1 enhancements*
*Researched: 2026-03-13*
