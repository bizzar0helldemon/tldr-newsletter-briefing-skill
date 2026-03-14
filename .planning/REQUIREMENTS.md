# Requirements: TLDR Newsletter Briefing Skill

**Defined:** 2026-03-13
**Core Value:** Demonstrate composable systems thinking — small, reusable primitives that combine into powerful capabilities

## v1.0 Requirements (Complete)

Shipped 2026-03-13. All verified.

### Skill Architecture

- [x] **ARCH-01**: SKILL.md orchestrator with valid YAML frontmatter (name, description, tools)
- [x] **ARCH-02**: Reference-file primitives in `skills/` directory (research.md, summarize.md, format.md)
- [x] **ARCH-03**: SKILL.md stays under 500 lines with details pushed to reference files

### Research

- [x] **RSRC-01**: User can provide a topic and audience to trigger web search for recent developments
- [x] **RSRC-02**: User can provide URLs/articles as input instead of or alongside web search
- [x] **RSRC-03**: Research primitive outputs structured data (title, source, date, key facts, significance)

### Summarization

- [x] **SUMM-01**: Each item formatted in TLDR style (headline, 1-2 sentence summary, 2-4 key bullets, TLDR line)
- [x] **SUMM-02**: Tone matches TLDR voice — informed, concise, peer-to-peer, written by builders for builders
- [x] **SUMM-03**: Items assigned to TLDR-style categories (Big Tech & Startups, AI, Programming, etc.)

### Output

- [x] **OUTP-01**: Produces 5-8 briefing items per invocation in clean markdown
- [x] **OUTP-02**: Items grouped by category with consistent structure

### Documentation

- [x] **DOCS-01**: README serves as clean hiring manager entry point (what it does, how to use, architecture overview)
- [x] **DOCS-02**: Example output demonstrates real value on a real topic (not placeholder content)

## v1.1 Requirements

Architecture depth, research enhancements, and documentation capstone.

### Architecture Depth

- [ ] **ARCH-04**: Data contracts formalized with named types (ResearchItem, TLDRItem), required/optional markers, and producer/consumer mapping across all primitives
- [ ] **ARCH-05**: Cross-domain reusability demonstrated with a working example output on a non-AI topic

### Research Enhancements

- [ ] **RSRC-04**: Deduplication enhanced with explicit multi-signal criteria (same-announcement test, source authority, completeness scoring)
- [ ] **RSRC-05**: Multi-query strategy expanded with 1-2 additional search angles for broader recall

### Documentation Depth

- [ ] **DOCS-03**: DESIGN.md documenting architectural decisions, data flow invariants, and composability rationale (150-line cap, decision log format)
- [ ] **DOCS-04**: DESIGN.md connects design choices to TLDR's hiring needs (composable skills, non-technical enablement, cross-system reuse)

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

### v1.0 (Complete)

| Requirement | Phase | Status |
|-------------|-------|--------|
| ARCH-01 | Phase 1: Skill Architecture | Complete |
| ARCH-02 | Phase 1: Skill Architecture | Complete |
| ARCH-03 | Phase 1: Skill Architecture | Complete |
| RSRC-01 | Phase 2: Research Primitive | Complete |
| RSRC-02 | Phase 2: Research Primitive | Complete |
| RSRC-03 | Phase 2: Research Primitive | Complete |
| SUMM-01 | Phase 3: Summarize Primitive | Complete |
| SUMM-02 | Phase 3: Summarize Primitive | Complete |
| SUMM-03 | Phase 3: Summarize Primitive | Complete |
| OUTP-01 | Phase 4: Format and Orchestrate | Complete |
| OUTP-02 | Phase 4: Format and Orchestrate | Complete |
| DOCS-01 | Phase 5: Documentation and Polish | Complete |
| DOCS-02 | Phase 5: Documentation and Polish | Complete |

### v1.1 (Active)

| Requirement | Phase | Status |
|-------------|-------|--------|
| ARCH-04 | Phase 6: Contracts and Invariants | Pending |
| ARCH-05 | Phase 8: Cross-Domain Validation | Pending |
| RSRC-04 | Phase 7: Research Enhancement | Pending |
| RSRC-05 | Phase 7: Research Enhancement | Pending |
| DOCS-03 | Phase 9: DESIGN.md Capstone | Pending |
| DOCS-04 | Phase 9: DESIGN.md Capstone | Pending |

**Coverage:**
- v1.0 requirements: 13 total (13 complete)
- v1.1 requirements: 6 total
- Mapped to phases: 6/6
- Unmapped: 0

---
*Requirements defined: 2026-03-13*
*Last updated: 2026-03-13 after v1.1 roadmap creation*
