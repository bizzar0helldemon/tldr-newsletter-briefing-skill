# Requirements: TLDR Newsletter Briefing Skill

**Defined:** 2026-03-13
**Core Value:** Demonstrate composable systems thinking — small, reusable primitives that combine into powerful capabilities

## v1 Requirements

Requirements for initial release. Each maps to roadmap phases.

### Skill Architecture

- [ ] **ARCH-01**: SKILL.md orchestrator with valid YAML frontmatter (name, description, tools)
- [ ] **ARCH-02**: Reference-file primitives in `skills/` directory (research.md, summarize.md, format.md)
- [ ] **ARCH-03**: SKILL.md stays under 500 lines with details pushed to reference files

### Research

- [ ] **RSRC-01**: User can provide a topic and audience to trigger web search for recent developments
- [ ] **RSRC-02**: User can provide URLs/articles as input instead of or alongside web search
- [ ] **RSRC-03**: Research primitive outputs structured data (title, source, date, key facts, significance)

### Summarization

- [ ] **SUMM-01**: Each item formatted in TLDR style (headline, 1-2 sentence summary, 2-4 key bullets, TLDR line)
- [ ] **SUMM-02**: Tone matches TLDR voice — informed, concise, peer-to-peer, written by builders for builders
- [ ] **SUMM-03**: Items assigned to TLDR-style categories (Big Tech & Startups, AI, Programming, etc.)

### Output

- [ ] **OUTP-01**: Produces 5-8 briefing items per invocation in clean markdown
- [ ] **OUTP-02**: Items grouped by category with consistent structure

### Documentation

- [ ] **DOCS-01**: README serves as clean hiring manager entry point (what it does, how to use, architecture overview)
- [ ] **DOCS-02**: Example output demonstrates real value on a real topic (not placeholder content)

## v2 Requirements

Deferred to future release. Tracked but not in current roadmap.

### Architecture Depth

- **ARCH-04**: Structured data contracts documented between primitives (input/output specs)
- **ARCH-05**: Cross-domain reusability explicitly demonstrated (examples of other workflows each primitive could power)

### Research Enhancements

- **RSRC-04**: Deduplication of overlapping stories about the same event
- **RSRC-05**: Multi-query search strategy (search from multiple angles per topic)

### Documentation Depth

- **DOCS-03**: DESIGN.md documenting architectural rationale and composability philosophy
- **DOCS-04**: Explicit connection between design choices and TLDR's hiring needs

## Out of Scope

| Feature | Reason |
|---------|--------|
| Backend server or API | Deliverable is a Claude Code skill, not a web app |
| UI/frontend | Output is markdown, invoked from CLI |
| External API integrations (HubSpot, Sponsy, Slack) | Designed for but not implemented in demo |
| Automated publishing | Output is a draft for human editing |
| Multi-newsletter generation | One topic per invocation keeps scope focused |
| Real-time chat or notifications | Not relevant to skill architecture demo |
| Persistent memory across invocations | Adds complexity without demonstrating core competency |

## Traceability

Which phases cover which requirements. Updated during roadmap creation.

| Requirement | Phase | Status |
|-------------|-------|--------|
| ARCH-01 | Phase 1: Skill Architecture | Pending |
| ARCH-02 | Phase 1: Skill Architecture | Pending |
| ARCH-03 | Phase 1: Skill Architecture | Pending |
| RSRC-01 | Phase 2: Research Primitive | Pending |
| RSRC-02 | Phase 2: Research Primitive | Pending |
| RSRC-03 | Phase 2: Research Primitive | Pending |
| SUMM-01 | Phase 3: Summarize Primitive | Pending |
| SUMM-02 | Phase 3: Summarize Primitive | Pending |
| SUMM-03 | Phase 3: Summarize Primitive | Pending |
| OUTP-01 | Phase 4: Format and Orchestrate | Pending |
| OUTP-02 | Phase 4: Format and Orchestrate | Pending |
| DOCS-01 | Phase 5: Documentation and Polish | Pending |
| DOCS-02 | Phase 5: Documentation and Polish | Pending |

**Coverage:**
- v1 requirements: 13 total
- Mapped to phases: 13
- Unmapped: 0

---
*Requirements defined: 2026-03-13*
*Last updated: 2026-03-13 after roadmap creation*
