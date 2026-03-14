# Project Research Summary

**Project:** TLDR Newsletter Briefing Skill — v1.1 Enhancements
**Domain:** Claude Code SKILL.md — Composable AI Skill for Newsletter Automation
**Researched:** 2026-03-13
**Confidence:** HIGH

## Executive Summary

This research covers the v1.1 milestone for a completed, working Claude Code skill. The v1.0 build (SKILL.md orchestrator, three composable primitives, voice reference, example output, README) is already shipped. The v1.1 milestone is a documentation and polish milestone, not a functional rework. The key finding from ARCHITECTURE.md is unambiguous: deduplication (RSRC-04), multi-query search (RSRC-05), and data contracts (ARCH-04) are already implemented in the existing primitives. The actual new work is one new file (DESIGN.md) and one new example output, plus minor refinements to research.md and README.md.

The recommended approach is to write a DESIGN.md at the project root that answers WHY the architecture looks the way it does — not what it does (README covers that) — and to prove cross-domain reusability with one concrete working example, not prose descriptions. The DESIGN.md is the highest-leverage deliverable: it transforms the portfolio piece from "I built a thing" to "I think in systems." The content already exists in the codebase; the work is surfacing it as defensible architectural decisions. STACK.md confirms no new tools or dependencies are needed — all v1.1 features are achievable through tightening existing markdown files.

The primary risks are over-engineering and over-explaining. PITFALLS.md identifies three critical failure modes: a DESIGN.md that reads like a textbook instead of a decision log (destroys credibility), data contracts that create coupling instead of clarity (contradicts the composability claim), and cross-domain reuse examples that are hypothetical rather than proven (worse than not including them). All three are prevented by the same discipline: do less, more precisely. The secondary risk is modifying the working pipeline unnecessarily and introducing regressions — since there are no automated tests, every primitive edit requires a full pipeline run to verify.

---

## Key Findings

### Recommended Stack

v1.1 adds zero new dependencies. The entire milestone is achievable by editing and creating markdown files. This is the correct outcome: adding external tooling (JSON Schema validators, embedding models, testing frameworks) would undermine the skill's core thesis that Claude's native capabilities are sufficient for powerful composable workflows.

**Core technologies (unchanged from v1.0):**
- **Claude Code SKILL.md (Agent Skills 2.0+):** No new frontmatter fields needed for v1.1 features
- **WebSearch (`web_search_20260209`):** Same tool, v1.1 refines query construction in research.md — more calls (up to 4-5 per invocation) but no new capabilities
- **Markdown tables:** The correct format for data contracts in a prompt architecture context — Claude reads and follows these; JSON Schema would be non-functional theater
- **Simplified MADR format:** The recommended format for DESIGN.md architectural decisions (Context / Decision / Rationale / Consequences), simplified from full MADR which has overhead inappropriate for a solo portfolio project

**What NOT to add (explicitly researched):** JSON Schema for contracts, vector embeddings for dedup, separate skill files per reuse demo, OpenAPI documentation, Mermaid diagrams, MCP server integration code, automated testing frameworks.

### Expected Features

**Must have (table stakes for v1.1 to justify the milestone):**
- DESIGN.md architectural rationale document — separates "how to use" from "why it's built this way"; the single highest-signal deliverable for a hiring evaluation
- Explicit data contracts between primitives — the composability claim must be concrete and verifiable, not aspirational; extract and formalize existing implicit contracts from primitive files
- Architectural invariants documented — 5-8 rules the system follows with rationale; the highest-signal section of DESIGN.md for a systems-thinking evaluation
- Cross-domain reuse documentation — one concrete working example (not prose) proving the skill generalizes beyond AI newsletter topics

**Should have (differentiators, P2 priority):**
- Story deduplication enhancement — tighten the existing Step 5 in research.md with explicit semantic grouping criteria for same-announcement detection
- Multi-query search refinement — add one primary-source query angle (`{topic} official blog announcement {year}`) to the existing 3-query pattern; cap at 4 queries
- Contract versioning philosophy — 1-2 paragraphs documenting additive-only change rules; shows production-grade thinking
- Source authority scoring rubric — formalize the existing implicit priority cascade (primary > complete > recent) in research.md

**Defer to v2+:**
- Alternative format templates (non-TLDR output formats)
- MCP server integration implementation
- Multi-topic orchestration across verticals
- Batch processing features

### Architecture Approach

v1.1 is a documentation milestone. The runtime architecture is unchanged: SKILL.md orchestrates three sequential primitives (research → summarize → format) with data flowing through conversation context as structured items. No new primitives, no new data flows, no contract modifications. The total change surface is: one new file (DESIGN.md), one minor README addition (pointer to DESIGN.md), and one new example file. ARCHITECTURE.md confirmed that field-by-field contract alignment between all three primitives is already correct — there is nothing to fix, only to document.

**Major components (unchanged):**
1. **SKILL.md (Orchestrator)** — sequences primitives, handles argument parsing, no independent logic beyond pipeline wiring
2. **skills/research.md (Research Primitive)** — WebSearch + WebFetch, structured item extraction, story-level deduplication, multi-query coverage
3. **skills/summarize.md (Summarize Primitive)** — transforms structured items into TLDR-voice summaries with defined headline/bullets/tldr/category shape
4. **skills/format.md (Format Primitive)** — assembles items into categorized markdown briefing
5. **DESIGN.md (NEW)** — architectural rationale, cross-boundary contract view, invariants, reuse patterns, TLDR hiring connection
6. **skills/voice.md (Unchanged)** — shared editorial voice reference consumed by summarize.md

**Verified contract alignment (from ARCHITECTURE.md):**
- Research output fields → Summarize input fields: all exact matches (title, source_url, date, summary, key_facts)
- Summarize output fields → Format input fields: all exact matches (headline, summary, details, tldr, category, source_url)

### Critical Pitfalls

1. **DESIGN.md reads like a textbook, not a decision log** — Avoid by using the Decision → Context → Alternatives → Why This One format throughout. Every section must reference actual file names, data shapes, and concrete tradeoffs in this project. If a paragraph could apply to any project, delete it. Keep under 150 lines. Detection: sections starting with "Composability is..." or exceeding 200 lines.

2. **Data contracts create coupling instead of clarity** — Each primitive's contract must describe what IT needs and produces, independently — not "accepts output of research.md." The test: can you describe what format.md accepts without naming summarize.md? If not, the contract is coupling disguised as documentation. Avoid creating a separate `contracts/` directory or `DATA_CONTRACTS.md` — refine existing input/output tables in-place.

3. **Cross-domain reuse examples are hypothetical** — "Could be used for" language without a working demo is worse than the existing README description. Pick ONE example and execute it end-to-end with an actual output file in `examples/`. Best candidate: summarize.md on non-newsletter input (meeting action items → TLDR-style summary). The primitive's structured summarization capability is genuinely generic.

4. **Unnecessary primitive edits break the working pipeline** — There are no automated tests. Every research.md edit requires a full pipeline run (SKILL.md → research → summarize → format → output) before shipping. The existing dedup and multi-query implementations satisfy requirements as written. Enhancement scope: tighten wording, add edge case criteria. Do not restructure.

5. **File sprawl dilutes quality** — v1.1 adds exactly 2 new files: DESIGN.md and one cross-domain example. Everything else is edits to existing files. No new directories. A hiring manager who opens the repo and sees 15 files wonders which ones matter; 10 well-chosen files with zero filler signals better judgment.

---

## Implications for Roadmap

Research converges on a clear, sequential 4-phase build order for v1.1. The dependency graph is explicit: DESIGN.md is the capstone and requires everything else to be proven first. Primitive refinements are prerequisites for the cross-domain demo. The cross-domain demo validates the whole system.

### Phase 1: Foundation — Formalize Contracts and Invariants
**Rationale:** DESIGN.md cannot be written credibly without first extracting and verifying the data contracts and architectural rules. This is desk work (read existing files, document what you find) with no implementation risk. The contracts already exist implicitly — Phase 1 makes them explicit.
**Delivers:** Formal contract definitions for all three primitive boundaries (ResearchItem, TLDRItem, BriefingDocument shapes), 5-8 architectural invariants with rationale, and a cross-boundary contract traceability view (research → summarize → format field mapping)
**Addresses:** Data contracts formalization (P1), architectural invariants (P1)
**Avoids:** Writing DESIGN.md before understanding what you have, creating coupling instead of clarity (Pitfall 2)

### Phase 2: Primitive Refinement — Enhance research.md
**Rationale:** Multi-query and dedup enhancements belong together since multi-query feeds better candidates into dedup. These are the only primitive file edits in v1.1 — keeping them in one phase reduces regression risk (one full pipeline run validates both). Enhancement scope is narrow: tighter language, one additional query angle, explicit edge case criteria for dedup.
**Delivers:** research.md with one additional primary-source query template (4 total), explicit semantic grouping criteria in Step 5, and source authority scoring rubric formalized as a decision table
**Addresses:** Multi-query search enhancement (P1), story deduplication enhancement (P1)
**Avoids:** Over-engineering dedup with algorithmic complexity (Pitfall 4), adding too many queries (Pitfall 5), breaking the working pipeline (Pitfall 7)

### Phase 3: Validation — Cross-Domain Example
**Rationale:** Running the enhanced skill on a non-AI topic proves generalization and serves as the integration test for Phase 2 changes. The output file is the proof — prose descriptions are not. This phase validates that multi-query works for different domains and dedup handles different story patterns. Do this before writing DESIGN.md so reuse claims are backed by evidence.
**Delivers:** One example output in `examples/` on a completely different topic (e.g., developer tools or cloud infrastructure), and a concrete reuse scenario using an existing primitive unmodified on non-newsletter input
**Addresses:** Cross-domain reuse demonstration (P1), second example output (P1)
**Avoids:** Hypothetical "imagine if" reuse claims (Pitfall 3), DESIGN.md claims that contradict what the code actually does

### Phase 4: Capstone — DESIGN.md and README Update
**Rationale:** DESIGN.md synthesizes everything established in Phases 1-3 into a coherent architectural narrative. It is written last because its credibility depends on the contracts being verified (Phase 1), the primitives being validated (Phase 2), and the reuse being proven (Phase 3). The README update is one line pointing to DESIGN.md.
**Delivers:** DESIGN.md (150 lines max) covering system philosophy, data contract cross-boundary view, architectural invariants, cross-domain reuse worked examples, contract versioning philosophy, and TLDR hiring connection. README.md with DESIGN.md pointer added.
**Addresses:** DESIGN.md (P1), contract versioning philosophy (P2), TLDR hiring connection (P1)
**Avoids:** Textbook architecture essay (Pitfall 1), contradicting README (Pitfall 9), file sprawl (Pitfall 6)

### Phase Ordering Rationale

- **Contracts before DESIGN.md:** You cannot write "here is why the architecture is shaped this way" before verifying the shape. Phase 1 is prerequisite research, not implementation.
- **Primitive refinements before cross-domain demo:** Better multi-query and dedup produce higher-quality output on the validation topic. The demo validates the enhancements, not the original implementation.
- **Cross-domain demo before DESIGN.md:** The reuse patterns section of DESIGN.md must describe something that works, not something that might work. Phase 3 provides the evidence Phase 4 documents.
- **DESIGN.md last:** It is the capstone, not the foundation. Writing it first produces theory; writing it last produces documentation of proven decisions.

### Research Flags

Phases that follow standard patterns (skip deeper research during planning):
- **Phase 1 (Foundation):** Pure extraction and documentation of what already exists in the codebase. No technical unknowns.
- **Phase 2 (Primitive Refinement):** Multi-query and dedup patterns are well-researched and scoped narrowly. The one unknown is empirical (does the 4th query angle improve output?) — validate by running the skill during the phase, not by additional research.
- **Phase 3 (Validation):** Running the skill on a new topic is empirical. No research needed — just execute and evaluate.
- **Phase 4 (DESIGN.md):** MADR format is established. Content is determined by Phases 1-3. The only judgment call is length discipline (stay under 150 lines).

No phases require `/gsd:research-phase` — the research is complete and the scope is fully defined.

---

## Confidence Assessment

| Area | Confidence | Notes |
|------|------------|-------|
| Stack | HIGH | v1.1 adds no new tools. Official Anthropic docs confirm the existing stack. All "what NOT to add" decisions are grounded in first-principles analysis of what Claude Skills actually execute. |
| Features | HIGH | Feature scope is derived from direct codebase analysis (what exists) + portfolio evaluation patterns (what signals systems thinking). The P1/P2 prioritization is opinionated but defensible. |
| Architecture | HIGH | ARCHITECTURE.md includes field-by-field contract verification from reading actual source files. The "most v1.1 requirements are already implemented" finding is a primary-source conclusion, not inference. |
| Pitfalls | HIGH | Pitfalls are grounded in ADR literature, portfolio evaluation research, and direct analysis of the existing codebase's strengths. The three critical pitfalls are consistent across all four research files independently. |

**Overall confidence:** HIGH

### Gaps to Address

- **DESIGN.md length discipline:** The 150-line target is a judgment call. The content (contracts, invariants, reuse, hiring connection) may resist that compression. If so, cut the hiring connection section (weakest standalone value) or the contract versioning philosophy. Keep the invariants and cross-boundary contract view — those are the highest-signal sections.
- **Cross-domain example topic selection:** FEATURES.md recommends "developer tools" or "cloud infrastructure" as the validation topic. PITFALLS.md warns that the research primitive has newsletter-specific assumptions. The recommended approach (use summarize.md on non-newsletter input rather than running the full pipeline on a new topic) is the safer proof of composability — validate this during Phase 3 before committing to an approach.
- **README length constraint:** PITFALLS.md warns to keep README under 100 lines after the DESIGN.md pointer addition. The existing README is 88 lines. A single pointer line keeps this under budget — but verify before shipping.

---

## Sources

### Primary (HIGH confidence)
- Direct codebase analysis — `SKILL.md`, `skills/research.md`, `skills/summarize.md`, `skills/format.md`, `skills/voice.md`, `README.md` (all primary sources from this project)
- [Claude Code Skills Documentation](https://code.claude.com/docs/en/skills) — SKILL.md format, capabilities, constraints
- [Skill Authoring Best Practices](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices) — progressive disclosure, conciseness guidance
- [MADR — Markdown Architectural Decision Records](https://adr.github.io/madr/) — ADR format for DESIGN.md structure

### Secondary (MEDIUM confidence)
- [RAG Multi-Query Rewrite Strategy — ACM](https://dl.acm.org/doi/10.1145/3728199.3728221) — multi-query diversity improves recall; informs 4-5 query cap decision
- [Newscatcher: Articles Deduplication](https://www.newscatcherapi.com/docs/v3/documentation/guides-and-concepts/articles-deduplication) — 80% of news articles are duplicates; dedup is the primary quality gate
- [DMQR-RAG: Diverse Multi-Query Rewriting in RAG](https://openreview.net/forum?id=lz936bYmb3) — query diversity over quantity; supports 4-query cap
- [matklad: ARCHITECTURE.md](https://matklad.github.io/2021/02/06/ARCHITECTURE.md.html) — bird's eye overview, codemap, invariants pattern for DESIGN.md
- [AWS: Architecture Decision Records Best Practices](https://aws.amazon.com/blogs/architecture/master-architecture-decision-records-adrs-best-practices-for-effective-decision-making/) — ADR conciseness and focus guidance

### Tertiary (MEDIUM/lower confidence)
- [Duplicate Detection with GenAI — Medium](https://medium.com/data-science/duplicate-detection-with-genai-ba2b4f7845e7) — LLM-based dedup at small scale is viable; confirms prompt-based approach
- [Reusable AI Agent Skills — DEV Community](https://dev.to/dmgjdagooc/the-rise-of-reusable-ai-agent-skills-how-skillssh-and-anthropic-are-changing-the-way-we-build-242d) — cross-domain skill reuse patterns
- [8Seneca: Software Engineer Portfolio Guide](https://www.8seneca.com/en/blog/technology/software-engineer-portfolio-guide-what-to-include-and-what-to-avoid) — portfolio quality over quantity; informs file count discipline
- [Springer: Cross-Domain Reuse Lessons Learned](https://link.springer.com/chapter/10.1007/978-3-642-38977-1_8) — genuine vs. forced reuse distinction

---

*Research completed: 2026-03-13*
*Ready for roadmap: yes*
