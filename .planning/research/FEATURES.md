# Feature Research

**Domain:** Claude Code Skill for newsletter briefing automation — v1.1 enhancements
**Researched:** 2026-03-13
**Confidence:** HIGH — grounded in existing codebase analysis, industry practices for data contracts and deduplication, and established architectural documentation patterns.

## Feature Landscape

This research covers ONLY the v1.1 milestone features. The v1.0 skill (SKILL.md orchestrator, research/summarize/format primitives, voice.md, example output, README) is already built and working.

### Table Stakes (Must-Have for v1.1)

Features that make the v1.1 milestone meaningful. Without these, the milestone doesn't justify its existence.

| Feature | Why Expected | Complexity | Notes |
|---------|--------------|------------|-------|
| DESIGN.md — Architectural rationale document | The v1.0 README is 88 lines targeting a hiring manager. A DESIGN.md shows the *why* behind decisions — composability philosophy, primitive boundaries, data flow rationale. This is what separates "I built a thing" from "I think in systems." The TLDR job posting explicitly asks for composable systems thinking. | LOW | Follow the ARCHITECTURE.md pattern (matklad): bird's eye overview, codemap, architectural invariants, cross-cutting concerns. Keep it under 200 lines. Not an ADR log — one living document explaining the current architecture. Opinionated, not exhaustive. |
| Explicit data contracts between primitives | The existing primitives have input/output contracts defined in prose tables within each .md file. Formalizing these into a contracts section of DESIGN.md (or a standalone contracts reference) makes the composability claim concrete and verifiable. A hiring manager can see: research outputs X, summarize expects X, therefore they compose. | LOW | The contracts already exist implicitly in the current skill files. The work is extraction, formalization, and cross-referencing — not invention. Define each contract as: name, fields with types, producer, consumer, validation rules. |
| Story deduplication enhancement | The v1.0 research.md already has a Step 5 "Deduplicate and Filter" that groups items by underlying event and picks the best source. The current approach is reasonable but relies entirely on Claude's judgment with no structured strategy. Enhancing this with explicit dedup criteria (title similarity signals, source overlap detection, temporal proximity rules) makes the dedup more reliable and documentable. | MEDIUM | The key insight from news aggregation industry (Newscatcher, Feedly): dedup works best as a multi-signal approach — title similarity, content overlap, temporal proximity, source authority scoring. For a Claude Skill (no embeddings/vector DB), the practical approach is structured prompt-based dedup with explicit criteria rather than algorithmic similarity. |
| Multi-query search strategy | The v1.0 research.md uses 3 hardcoded query templates. This works but is fragile — the queries don't adapt to topic characteristics. A multi-query strategy that generates varied query angles (breadth, depth, recency, technical specificity) based on the topic and audience produces more diverse, higher-quality research. | MEDIUM | RAG literature (DMQR-RAG, RAG-Fusion) shows that diverse query reformulation significantly improves recall. For a Claude Skill, this means: analyze the topic to identify sub-angles, generate 4-6 targeted queries instead of 3 templated ones, and use query diversity scoring to ensure coverage breadth. |

### Differentiators (Portfolio Impact)

Features that elevate the demo from "competent" to "impressive" for the hiring evaluation.

| Feature | Value Proposition | Complexity | Notes |
|---------|-------------------|------------|-------|
| Cross-domain reuse demonstration | Generate a second example output on a completely different domain (e.g., "developer tools" or "cloud infrastructure") to prove the skill generalizes beyond AI. Then document in DESIGN.md how each primitive could be reused for non-newsletter workflows: research for sponsor analysis, summarize for Slack digests, format for different verticals. This directly addresses the job posting's emphasis on composable, reusable tooling for non-technical teammates. | LOW | The skill should already generalize — it takes topic and audience as parameters. The work is: (1) run the skill on a different topic to produce a second example, (2) write a "Reuse Patterns" section in DESIGN.md showing concrete alternative compositions. No code changes needed if the skill is truly composable. |
| Contract versioning strategy | Document how contracts would evolve when primitives are updated independently. Include a versioning philosophy (e.g., additive-only changes are non-breaking, field removal requires a new contract version). This is overkill for a demo but shows production-grade systems thinking — exactly what the role demands. | LOW | 1-2 paragraphs in DESIGN.md. Not a full versioning implementation — a stated philosophy with examples. "Adding optional fields to the research output contract is non-breaking. Renaming or removing fields requires updating all downstream consumers." |
| Dedup with source authority scoring | Beyond basic story grouping, add explicit source authority preferences: primary sources (official blogs, press releases) beat secondary coverage, completeness of key_facts breaks ties, recency is the final tiebreaker. The v1.0 research.md already lists this priority but embedding it as a scored, documented strategy makes it more impressive. | LOW | The scoring already exists in research.md Step 5 as prose rules. Formalize into a decision table or scoring rubric in the research primitive. No algorithm change — just better documentation of the existing logic. |
| Architectural invariants section in DESIGN.md | Explicitly state the rules the system follows and WHY. Examples: "Primitives never call each other directly — orchestration happens only in SKILL.md" and "Research outputs facts without editorial voice — opinion enters only in summarize." These invariants are the kind of insight that signals deep architectural thinking. | LOW | 5-8 bullet points in DESIGN.md. Each invariant states the rule, why it exists, and what would break if violated. This is the highest-signal section for a hiring manager — it shows the builder understands the tradeoffs. |

### Anti-Features (Do Not Build for v1.1)

Features that seem logical as v1.1 enhancements but would hurt the demo's quality or focus.

| Feature | Why Requested | Why Problematic | Alternative |
|---------|---------------|-----------------|-------------|
| JSON Schema validation of contracts | "Make contracts machine-verifiable" | This is a Claude Skill (markdown-defined prompts), not a TypeScript API. Adding JSON Schema validation means building tooling around the skill that doesn't exist in the Claude Skills ecosystem. It's engineering theater — impressive-looking but disconnected from how Skills actually work. | Document contracts as structured markdown tables with field types and validation rules in prose. The contracts are enforced by the LLM following instructions, not by runtime schema validation. |
| Embedding-based semantic deduplication | "Use vector similarity for better dedup" | Requires an embedding model, vector storage, and similarity computation — none of which are available in a Claude Code Skill. The skill runs in Claude's native environment with WebSearch/WebFetch/Read/Write. Adding external dependencies contradicts the project's design principle of using Claude's native capabilities. | Structured prompt-based dedup with explicit criteria (title overlap, same announcement, same primary source, temporal proximity). Claude is good at this judgment task when given clear rules. |
| Automated contract testing | "Write tests that verify primitive outputs match contracts" | There's no test framework for Claude Skills. You can't unit test a prompt. Building a test harness would be a separate project and would distract from the skill itself. | Include a "How to verify" section in DESIGN.md that describes manual verification: run each primitive, check output against contract, confirm field presence and types. |
| Dynamic query count based on topic complexity | "Simple topics need 3 queries, complex topics need 8" | Over-engineering. The difference between 3 and 6 well-constructed queries is meaningful. The difference between 6 and 8 is noise. Dynamic scaling adds complexity without proportional value and makes the research primitive harder to reason about. | Fixed 4-6 query strategy with query diversity scoring. Document why this range works. |
| Multiple DESIGN.md documents (one per primitive) | "Each primitive should have its own design doc" | Fragmentation. Three separate design docs for a demo project creates navigation overhead without proportional insight. A single DESIGN.md that covers the whole system is more readable and more impressive as a portfolio piece. | One DESIGN.md covering the full system: philosophy, contracts, invariants, reuse patterns. Primitives document their own I/O contracts inline (they already do). |

## Feature Dependencies

```
[DESIGN.md Document]
    └──requires──> [Data Contracts Formalization]
    │                  └──extracted from──> [Existing primitive I/O tables]
    └──requires──> [Architectural Invariants]
    │                  └──derived from──> [Existing SKILL.md orchestration pattern]
    └──enhanced by──> [Cross-Domain Reuse Documentation]
    └──enhanced by──> [Contract Versioning Strategy]

[Multi-Query Search Enhancement]
    └──modifies──> [research.md Step 1: Construct Search Queries]
    └──feeds better input to──> [Story Deduplication Enhancement]

[Story Deduplication Enhancement]
    └──modifies──> [research.md Step 5: Deduplicate and Filter]
    └──informed by──> [Data Contracts] (dedup operates on contract-defined fields)

[Cross-Domain Reuse Demo]
    └──requires──> [Multi-Query Search] (to produce quality output on new topic)
    └──requires──> [Story Deduplication] (to handle diverse search results)
    └──produces──> [Second Example Output]
    └──informs──> [DESIGN.md Reuse Patterns section]
```

### Dependency Notes

- **DESIGN.md requires contracts and invariants first:** You can't write a credible architecture document without having formalized what the contracts are and what rules the system follows. Extract contracts from existing primitives, then write the document.
- **Multi-query feeds dedup:** Better, more diverse queries produce more candidate items, which makes dedup more important. Enhance queries first, then dedup.
- **Cross-domain demo validates everything:** Running the skill on a new topic is the integration test. It validates that multi-query works for different domains, dedup handles different story patterns, and the primitives truly generalize. Do this last.
- **DESIGN.md is the capstone:** It synthesizes all the other v1.1 work into a coherent narrative. Write it after the primitives are enhanced and the second example proves generalization.

## v1.1 Build Order

This replaces the MVP section since v1.0 is already shipped.

### Phase A: Foundation (Do First)

- [ ] **Formalize data contracts** — Extract I/O contracts from research.md, summarize.md, format.md into a structured reference. Define field names, types, required vs. optional, and which primitive produces/consumes each contract.
- [ ] **Document architectural invariants** — List 5-8 rules the system follows (orchestration-only in SKILL.md, facts-only in research, opinion-only in summarize, etc.) with rationale.

### Phase B: Primitive Enhancement (Do Second)

- [ ] **Multi-query search strategy** — Replace 3 hardcoded query templates with 4-6 topic-adaptive queries. Add query diversity criteria: at least one broad, one narrow/technical, one event-focused, one audience-specific. Document the strategy in research.md.
- [ ] **Story deduplication enhancement** — Add explicit dedup criteria to research.md Step 5: title overlap signals, same-announcement detection, source authority scoring rubric, temporal proximity window. Make the existing implicit logic explicit and documentable.

### Phase C: Validation (Do Third)

- [ ] **Cross-domain example output** — Run the enhanced skill on a non-AI topic (e.g., "developer tools", "cloud infrastructure", or "cybersecurity") to produce a second example that proves generalization.
- [ ] **Reuse patterns documentation** — Write concrete examples of how each primitive could serve other TLDR workflows: research for sponsor vetting, summarize for Slack digests, format for different newsletter verticals.

### Phase D: Capstone (Do Last)

- [ ] **DESIGN.md** — Assemble the architecture document: system overview, codemap, data contracts reference, architectural invariants, reuse patterns, contract versioning philosophy. This is the single highest-impact deliverable for the hiring evaluation.

## Feature Prioritization Matrix

| Feature | Portfolio Impact | Implementation Cost | Priority |
|---------|-----------------|---------------------|----------|
| DESIGN.md architecture document | HIGH | LOW | P1 |
| Data contracts formalization | HIGH | LOW | P1 |
| Architectural invariants | HIGH | LOW | P1 |
| Cross-domain reuse documentation | HIGH | LOW | P1 |
| Multi-query search enhancement | MEDIUM | MEDIUM | P1 |
| Story deduplication enhancement | MEDIUM | MEDIUM | P1 |
| Second example output | MEDIUM | LOW | P1 |
| Contract versioning philosophy | MEDIUM | LOW | P2 |
| Source authority scoring rubric | LOW | LOW | P2 |

**Priority key:**
- P1: Core v1.1 deliverable — the milestone is incomplete without it
- P2: Polish — adds depth if time permits, can be folded into DESIGN.md as brief sections

## What "Good" Looks Like for Each Feature

### Data Contracts

**Expected behavior:** Each primitive's input and output is defined as a named contract with typed fields. The research primitive produces a `ResearchItemList` contract; the summarize primitive consumes `ResearchItemList` and produces `TLDRItemList`; the format primitive consumes `TLDRItemList` and produces `BriefingDocument`. Each contract has:
- A name (e.g., `ResearchItem`)
- Field definitions with types (string, list, enum)
- Required vs. optional markers
- Validation rules in prose (e.g., "key_facts must contain 3-5 items")
- Producer and consumer identification

**Industry pattern:** Data contracts in composable systems act as the "API surface" between components. They enable independent evolution — a producer can add optional fields without breaking consumers. The key insight: contracts define *what*, not *how*. The research primitive's contract says "output includes key_facts: list of 3-5 strings" but says nothing about whether those facts came from web search or URL ingestion.

### Multi-Query Search

**Expected behavior:** Instead of 3 templated queries, the research primitive analyzes the topic and audience to generate 4-6 queries with intentional diversity:
1. **Broad coverage:** Recent news and developments
2. **Technical depth:** Implementation details, benchmarks, specifications
3. **Event-focused:** Launches, releases, announcements
4. **Audience-specific:** Relevance to the target audience's daily work
5. **Contrarian/critical:** Limitations, criticisms, alternatives (prevents echo chamber)
6. **Adjacent innovation:** Related developments the audience should know about

**Industry pattern:** DMQR-RAG research shows that queries with varying information quantities retrieve more diverse documents. RAG-Fusion demonstrates that combining results from reformulated queries through rank fusion improves recall significantly. For a Claude Skill, this translates to: generate more varied queries, don't just template-fill the same pattern three times.

### Story Deduplication

**Expected behavior:** After gathering candidates from multiple queries, the dedup step groups items by underlying story (not by URL) and picks the best representative. Explicit criteria:
1. **Same announcement test:** Do two items describe the same underlying event, product launch, or development?
2. **Source authority ranking:** Primary source (official blog/press release) > major tech press > aggregator/commentary
3. **Completeness scoring:** Item with more populated key_facts wins ties
4. **Recency tiebreaker:** Most recent publication date wins final ties
5. **User-provided URL preference:** If a user explicitly provided a URL covering this story, that version always wins

**Industry pattern:** Newscatcher uses a three-stage approach: semantic similarity (cosine > 0.95), Levenshtein refinement (0.97 for titles, 0.92 for content), and authority scoring. For a Claude Skill without vector operations, the equivalent is structured judgment criteria that Claude can apply consistently. The key insight: 80% of news articles are duplicates of another article (Newscatcher data). Dedup is not edge-case handling — it's the primary quality gate.

### Cross-Domain Reuse

**Expected behavior:** Two demonstrations:
1. **Second example output** — A briefing on a completely different topic (not AI-related) that shows identical quality and format consistency. This proves the primitives generalize.
2. **Reuse patterns section** — Concrete, named examples of how each primitive could power other TLDR workflows:
   - Research primitive for sponsor/advertiser vetting (topic = company name, audience = sales team)
   - Summarize primitive for Slack digest generation (same input, shorter output format)
   - Format primitive for different newsletter verticals (same structure, different category taxonomy)

**Industry pattern:** Claude Skills best practices emphasize composability: "Treat each skill like a module — it should do one thing well and compose cleanly with others." Cross-domain reuse is the proof that composability isn't aspirational — it's actual. The strongest demonstration is not documentation claiming reuse but a second working example that proves it.

### DESIGN.md

**Expected behavior:** A single document (150-250 lines) that a hiring manager reads after README.md. It answers:
1. **What is this system?** — One-paragraph overview
2. **How is it structured?** — Codemap showing primitives and data flow
3. **What are the contracts?** — Formal I/O definitions between primitives
4. **What rules does it follow?** — Architectural invariants with rationale
5. **How would you reuse it?** — Concrete recomposition examples
6. **How would it evolve?** — Contract versioning philosophy

**Industry pattern:** The matklad ARCHITECTURE.md pattern is the gold standard: "Start with a bird's eye overview, specify a codemap, name important modules, state architectural invariants, delineate layer boundaries." Key principle: keep it short enough that every contributor reads it, and only specify things unlikely to frequently change. For this demo, DESIGN.md is the intellectual centerpiece — it shows the builder thinks in systems, not just prompts.

## Sources

- [matklad: ARCHITECTURE.md](https://matklad.github.io/2021/02/06/ARCHITECTURE.md.html) — canonical reference for architecture documentation in code repos
- [Newscatcher: Articles Deduplication](https://www.newscatcherapi.com/docs/v3/documentation/guides-and-concepts/articles-deduplication) — three-stage dedup approach (semantic similarity, Levenshtein, authority scoring)
- [Feedly: Optimizing News Aggregation: Clustering and Deduplication](https://feedly.com/engineering/posts/reducing-clustering-latency) — production dedup at scale
- [DMQR-RAG: Diverse Multi-Query Rewriting in RAG](https://openreview.net/forum?id=lz936bYmb3) — evidence that diverse query reformulation improves retrieval
- [Agentic RAG Survey](https://arxiv.org/abs/2501.09136) — multi-query decomposition patterns
- [AWS: Architecture Decision Records Best Practices](https://aws.amazon.com/blogs/architecture/master-architecture-decision-records-adrs-best-practices-for-effective-decision-making/) — ADR principles applicable to DESIGN.md
- [Claude Code Docs: Extend Claude with Skills](https://code.claude.com/docs/en/skills) — skill composability patterns
- [Anthropic: Equipping Agents with Skills](https://www.anthropic.com/engineering/equipping-agents-for-the-real-world-with-agent-skills) — official skill architecture guidance
- [Atlan: Data Contracts Explained](https://atlan.com/data-contracts/) — data contract fundamentals for composable systems
- [OpenBMC Design Template](https://github.com/openbmc/docs/blob/master/designs/design-template.md) — design document template reference

---
*Feature research for: Claude Code Skill — TLDR Newsletter Briefing v1.1 Enhancements*
*Researched: 2026-03-13*
