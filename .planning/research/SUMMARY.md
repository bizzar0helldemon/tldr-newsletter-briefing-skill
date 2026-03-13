# Project Research Summary

**Project:** TLDR Newsletter Briefing Skill
**Domain:** Claude Code SKILL.md — Composable AI Skill for Newsletter Automation
**Researched:** 2026-03-13
**Confidence:** HIGH

## Executive Summary

This is a Claude Code SKILL.md portfolio project, not a traditional software application. The deliverable is prompt architecture — markdown files that Claude loads and executes using its native tools (WebSearch, WebFetch, Read, Write). There is no runtime, no server, no package manager. The quality bar is entirely about information architecture, prompt engineering, and composable skill design. Experts build this type of skill as a thin orchestrator over well-defined primitives, where each primitive has a clear input/output contract and could be reused in other workflows. The entire workflow is three sequential phases: research a topic via web search, summarize findings in TLDR's editorial voice, and format the output as a categorized newsletter briefing.

The recommended approach is a single SKILL.md orchestrator that references three procedural primitive files (`skills/research.md`, `skills/summarize.md`, `skills/format.md`). The orchestrator sequences the phases; the primitive files carry the domain-specific instructions. Data flows through the conversation context between phases as structured items — not prose — so each primitive has a defined interface. This architecture demonstrates composability visibly: another SKILL.md could reuse any primitive independently. The entire pipeline relies on Claude's built-in tools only, making it portable and zero-dependency.

The primary risks are architectural rather than technical: building fake composability (files that look independent but only work together), writing a SKILL.md that explains what Claude already knows (context bloat), and producing an example output that reads like generic AI rather than authentic TLDR voice. The secondary risk is portfolio misalignment — demonstrating generic AI skill-building without connecting the design to TLDR's specific domain and hiring needs. Both risks are preventable by front-loading the architecture decisions and treating the example output as a human-edited final deliverable, not a raw generation.

---

## Key Findings

### Recommended Stack

This project has no traditional software stack. The "stack" is Claude Code's built-in capabilities plus a set of markdown files that define skill behavior. All computation happens inside Claude — no external dependencies, no API keys, no runtime. This is a deliberate design point: the deliverable is proof that composable AI workflows can be defined in pure prompt architecture.

**Core technologies:**
- **Claude Code SKILL.md (Agent Skills 2.0):** The skill definition format — YAML frontmatter plus markdown body. This is the only supported format for Claude Code skills.
- **WebSearch (built-in, `web_search_20260209`):** Native web search for topic discovery in the research phase. Requires Claude Sonnet 4.6 or Opus 4.6 for dynamic filtering. Zero configuration.
- **WebFetch (built-in):** Fetches specific URLs and converts HTML to markdown. Used in the research phase when users provide source URLs directly.
- **Markdown output:** The natural output format for newsletter briefings — renders everywhere, editable, no dependencies.
- **`$ARGUMENTS` substitution:** Built-in parameter passing — topic and audience are passed via `$ARGUMENTS[0]` and `$ARGUMENTS[1]`.

**Critical constraints:**
- SKILL.md body must stay under 500 lines (official recommendation)
- Skill `name` field: lowercase + hyphens only, max 64 chars, no "claude" or "anthropic"
- File reference depth: one level from SKILL.md only — deeper nesting causes partial reads
- All file paths must use forward slashes (Windows backslashes are a documented anti-pattern)

### Expected Features

**Must have (table stakes for v1):**
- Web search-based topic research — without real sources, the output is hallucination, not a briefing
- TLDR-authentic output format: punchy headline, 1-2 sentence "so what," 2-4 key detail bullets, single-sentence TLDR line
- 5-8 items per briefing — fewer is a summary, not a briefing
- Topic + audience as required inputs — the minimum viable interface for a non-technical user
- Composable primitive architecture — this is table stakes for the hiring evaluation, not just the product
- TLDR category taxonomy (Big Tech & Startups, Programming, Science, Misc)
- One real, human-edited example output
- README and design documentation

**Should have (differentiators for v1/v1.x):**
- Source quality signals — URLs and dates with each item, for editorial verification
- Deduplication — consolidate overlapping stories from search results
- User-provided URL ingestion — editors can bring their own sources alongside web search
- Configurable parameters — item count, time window, category preferences with sensible defaults
- Explicit primitive reuse documentation — show how each primitive powers other workflows

**Defer (v2+):**
- Multi-topic orchestration (full newsletter across multiple topics)
- Integration interfaces for HubSpot, Slack, Sponsy (document the connection points, do not mock them)
- Alternative format templates beyond TLDR style
- Batch processing across TLDR verticals

### Architecture Approach

The recommended architecture is a single-skill orchestrator with reference-file primitives. One `SKILL.md` at the project root serves as the user-facing entrypoint and pipeline coordinator. Three files in `skills/` (`research.md`, `summarize.md`, `format.md`) are procedural instruction documents that the orchestrator reads on demand — they are not standalone skills (no SKILL.md of their own), but they are genuinely reusable: any other orchestrator could read `skills/research.md` for a completely different workflow. Data flows through the conversation context as structured items between phases, never as prose until the final format phase.

**Major components:**
1. **SKILL.md (Orchestrator)** — accepts topic + audience, sequences the three primitive phases, handles user input parsing, returns the final briefing
2. **skills/research.md (Research Primitive)** — discovers recent developments via WebSearch and WebFetch; outputs structured items with title, source URL, date, key facts, and significance — not prose
3. **skills/summarize.md (Summarize Primitive)** — transforms structured research items into TLDR-formatted summaries: headline, hook, bullets, TLDR line, category assignment; bakes in TLDR's builder-to-builder voice
4. **skills/format.md (Format Primitive)** — assembles summarized items into a complete newsletter briefing with category groupings, headers, separators, and quick links section
5. **examples/ai-agents-briefing.md** — real generated and hand-edited output demonstrating the skill works

**Key data contracts:**
- Research output: `{title, source, date, key_facts[], significance}` per item
- Summarize output: `{headline, hook, bullets[], tldr, category}` per item
- Format output: complete markdown briefing ready for editorial review

### Critical Pitfalls

1. **Fake composability** — primitives that only work in sequence because they reference each other's outputs implicitly. Avoid by giving each primitive a defined, generic input/output contract so it works on any content, not just the prior phase's output.
2. **Overexplaining to Claude** — SKILL.md bloats with definitions of newsletters, summarization, and bullet points. Claude already knows all of this. Only include what Claude cannot infer: TLDR's specific voice, structural conventions, and editorial judgment rules.
3. **Weak frontmatter** — description field that says what the skill does but not when to use it, or that uses first/second person instead of third. Claude uses this description to decide whether to invoke the skill from potentially 100+ available options.
4. **Example output that reads as AI, not TLDR** — LLMs default to hedged, journalistic language. The example must be hand-edited to match TLDR's direct, peer-to-peer voice and verified against a real TLDR newsletter issue.
5. **Portfolio misalignment** — demonstrating generic AI skill-building without connecting design decisions to TLDR's specific domain, editorial workflow, and hiring needs. The README must make this connection explicit.

---

## Implications for Roadmap

Based on the combined research, a 5-phase build order maps directly to component dependencies and risk surface.

### Phase 1: Skill Architecture and Project Structure
**Rationale:** Composability must be designed before implementation, not bolted on after. Architecture decisions made here (primitive boundaries, data contracts, file structure) cannot be changed cheaply later. This phase has zero code — it is design documentation and file scaffolding. Front-loading it avoids the "fake composability" pitfall that PITFALLS.md flags as the hardest to recover from.
**Delivers:** Project directory structure, primitive boundaries, data contracts between phases, SKILL.md frontmatter (drafted but not final), and `skills/` directory with placeholder files.
**Addresses:** Composable primitive architecture (table stakes), configurable parameters (design decision), SKILL.md frontmatter conventions.
**Avoids:** Fake composability (Pitfall 2), monolithic SKILL.md anti-pattern, Windows path references, context bloat.

### Phase 2: Research Primitive (`skills/research.md`)
**Rationale:** Everything downstream depends on structured research output. The summarize and format primitives cannot be tested without real research data. This is also the most technically interesting component (WebSearch + extraction + deduplication) and should be validated earliest to surface any issues with web search result quality or structure.
**Delivers:** A working `skills/research.md` that produces structured item data (`{title, source, date, key_facts[], significance}`) from a topic + audience query. Includes deduplication logic and graceful handling of low-quality results.
**Uses:** WebSearch (`web_search_20260209`), WebFetch (for optional URL ingestion).
**Implements:** Research Primitive component with defined output contract.

### Phase 3: Summarize Primitive (`skills/summarize.md`)
**Rationale:** Depends on Phase 2's output contract being finalized. This is the most brand-critical component — TLDR's voice lives here. The "builder-to-builder" tone calibration, the anti-hype rules, and the TLDR line format all must be precisely defined. Building this before the format phase means the output structure (headline, hook, bullets, tldr, category) is proven before format consumes it.
**Delivers:** A working `skills/summarize.md` that transforms research items into TLDR-formatted summaries with authentic voice. Includes explicit voice guidelines, anti-patterns ("don't write like a press release"), and category assignment rules.
**Implements:** Summarize Primitive component with defined input and output contracts.

### Phase 4: Format Primitive + SKILL.md Orchestrator (`skills/format.md` + `SKILL.md`)
**Rationale:** Format depends on the summarize output contract from Phase 3. The orchestrator is thin — it sequences the existing primitives and handles argument parsing. Building both in the same phase is efficient because the orchestrator has no independent logic beyond sequencing. Once primitives exist, the orchestrator is fast to write.
**Delivers:** A complete, invocable skill. `skills/format.md` assembles items into a categorized briefing. `SKILL.md` orchestrates the pipeline with proper frontmatter, `$ARGUMENTS` placement, and correct file references.
**Avoids:** Wrong frontmatter (Pitfall 3), nested reference anti-pattern, argument passing mistakes.

### Phase 5: Example Output, README, and Portfolio Polish
**Rationale:** Must come last because it requires the full pipeline to be working. The example is not an afterthought — it is the primary proof of value that the hiring manager evaluates first. It must be generated using the real skill and then hand-edited to match authentic TLDR voice. The README must connect architecture decisions explicitly to TLDR's stated needs.
**Delivers:** `examples/ai-agents-briefing.md` (real, human-edited output), `README.md` (hiring manager entry point with architecture diagram and usage), `DESIGN.md` (composability philosophy and integration roadmap for TLDR's systems).
**Avoids:** Example output that reads as AI (Pitfall 4), portfolio misalignment (Pitfall 5), README that describes without connecting to TLDR's needs.

### Phase Ordering Rationale

- **Architecture before implementation** because composability cannot be retrofitted. The pitfall research is unambiguous: fake composability is the hardest problem to recover from and the most likely failure mode.
- **Research before summarize** because the data contract Research → Summarize must be proven before Summarize can be built. Testing Summarize requires real Research output.
- **Summarize before format** because Format consumes Summarize's output structure. The category field in particular must be defined before Format can group items.
- **Orchestrator last among implementation phases** because it is thin and depends on all three primitives existing. Building it fourth means primitive interfaces are already proven.
- **Polish phase last** because portfolio-quality example output requires a working pipeline, and README accuracy requires the architecture to be final.

### Research Flags

Phases likely needing deeper research during planning:
- **Phase 2 (Research Primitive):** Web search result quality and deduplication logic are empirical — the right query structure and deduplication heuristics need iteration based on actual search results. Plan for 1-2 rounds of prompt refinement.
- **Phase 3 (Summarize Primitive):** TLDR's exact voice is a moving editorial target. Validate against multiple real TLDR newsletter issues (AI, DevOps, InfoSec verticals) before finalizing voice guidelines. The "TLDR line" format in particular has subtle conventions worth studying closely.

Phases with standard patterns (research-phase can be skipped):
- **Phase 1 (Architecture):** The architecture is fully documented in official Anthropic docs and confirmed by multiple sources. File structure, frontmatter rules, and data flow patterns are established with HIGH confidence.
- **Phase 4 (Orchestrator + Format):** Format primitive is largely mechanical (grouping, headers, separators). Orchestrator is thin sequential wiring. Standard patterns, low ambiguity.
- **Phase 5 (Polish):** README and documentation have no technical unknowns. Example output generation is empirical — just run the skill and edit.

---

## Confidence Assessment

| Area | Confidence | Notes |
|------|------------|-------|
| Stack | HIGH | Fully backed by official Anthropic documentation. Claude Code SKILL.md format, built-in tools, and frontmatter constraints are all from primary sources. |
| Features | MEDIUM | Based on competitor analysis and TLDR editorial research, not direct user testing. The table stakes are clear; the differentiators are reasoned inferences. Feature prioritization reflects the portfolio context (hiring evaluation), which is well-grounded but not empirically validated. |
| Architecture | HIGH | Official docs cover the orchestrator + reference-file pattern directly. Data flow patterns and anti-patterns are confirmed across multiple authoritative sources. |
| Pitfalls | HIGH | Verified against official Anthropic docs and community patterns. The top 5 pitfalls are consistently identified across independent sources. |

**Overall confidence:** HIGH

### Gaps to Address

- **TLDR voice calibration:** The exact editorial voice can only be calibrated by studying multiple recent TLDR newsletter issues across verticals. During Phase 3, pull 3-5 real issues and extract voice samples before writing `skills/summarize.md`. The research identified the conventions; implementation requires examples.
- **Web search query optimization:** The best query patterns for surfacing recent, relevant tech developments (as opposed to SEO content or press releases) is empirical. Phase 2 should include a prompt testing pass with 2-3 different topic queries before finalizing the research primitive.
- **Example topic selection:** The "AI agents for software engineers" example was specified in CLAUDE.md. It is a good choice (broad enough to surface many items, technical enough to demonstrate audience calibration). No gap here — proceed with confidence.
- **Integration documentation depth:** PITFALLS.md warns against mocking integrations with TLDR's systems (Sponsy, HubSpot, Slack). The DESIGN.md integration section should describe clean interface points without implementing them. The exact interface design will need a brief research pass during Phase 5 to describe the MCP tool patterns accurately.

---

## Sources

### Primary (HIGH confidence)
- [Claude Code Skills Documentation](https://code.claude.com/docs/en/skills) — SKILL.md format, frontmatter spec, progressive disclosure, advanced patterns
- [Skill Authoring Best Practices](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices) — conciseness, anti-patterns, evaluation criteria
- [Agent Skills Overview](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview) — platform capabilities and constraints
- [Claude Code Subagents Documentation](https://code.claude.com/docs/en/sub-agents) — `context: fork`, built-in agents, tool restrictions
- [Equipping agents for the real world with Agent Skills](https://claude.com/blog/equipping-agents-for-the-real-world-with-agent-skills) — Anthropic engineering blog on skill design philosophy

### Secondary (MEDIUM confidence)
- [Claude Agent Skills Deep Dive — Lee Hanchung](https://leehanchung.github.io/blogs/2025/10/26/claude-skills-deep-dive/) — architecture analysis and prompt expansion model
- [TLDR Newsletter Structure — Oreate AI](https://www.oreateai.com/blog/tldr-ai-newsletter-structure/) — format conventions and category taxonomy
- [Paved: TLDR Newsletter and the Art of Content Curation](https://www.paved.com/blog/tldr-newsletter-curation/) — editorial workflow and curation approach
- [MigmaAI: Top 10 AI Tools for Newsletter Creation 2026](https://migma.ai/blog/top-10-ai-tools-for-newsletter-creation-in-2026-mjzfd9vl) — competitor feature landscape
- [Claude Skills Architecture — Claude CN](https://claudecn.com/en/blog/claude-skills-architecture/) — progressive disclosure patterns

### Tertiary (MEDIUM/lower confidence)
- [Claude Skills Architecture Decoded — AI Monks](https://medium.com/aimonks/claude-skills-architecture-decoded-from-prompt-engineering-to-context-engineering-a6625ddaf53c) — context engineering patterns
- [10 Common Claude Code Mistakes — ClaudeWorld](https://claude-world.com/articles/common-beginner-mistakes/) — failure mode patterns
- [Developer Portfolio Mistakes — DEV Community](https://dev.to/matthewhou/ive-reviewed-200-developer-portfolios-90-make-the-same-4-mistakes-16kd) — portfolio alignment principles

---

*Research completed: 2026-03-13*
*Ready for roadmap: yes*
