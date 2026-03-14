# TLDR Newsletter Briefing Skill

## What This Is

A Claude Code SKILL.md that automates the research and drafting phase of a TLDR-style tech newsletter briefing. A user provides a topic and target audience (and optionally URLs to specific articles), and the skill produces a ready-to-edit markdown briefing with 5-8 items in TLDR's signature format. Built as a portfolio piece for TLDR's Senior Applied AI role, demonstrating composable systems thinking, domain understanding, and production-quality skill architecture. Features formalized data contracts, cross-domain reusability, and architectural documentation connecting design decisions to TLDR's hiring needs.

## Core Value

Demonstrate that the builder thinks in composable systems — small, reusable primitives that combine into powerful capabilities — which is the exact mindset TLDR needs for their first Applied AI engineer.

## Requirements

### Validated

- Composable skill architecture with genuinely reusable primitives (research, summarize, format) — v1.0
- Web search-based topic research for recent developments — v1.0
- User-provided URL/article ingestion as alternative or supplement to web search — v1.0
- TLDR-authentic voice and format (headline, summary, bullets, TLDR line) — v1.0
- 5-8 briefing items per output in structured markdown — v1.0
- Non-technical user invocation (simple topic + audience input) — v1.0
- Clean README as hiring manager entry point — v1.0
- Example output demonstrating real value on a real topic — v1.0
- ✓ Structured data contracts with named types (ResearchItem, TLDRItem, BriefingDocument), required/optional markers, and producer/consumer mapping — v1.1
- ✓ Cross-domain reusability demonstrated with developer tools briefing (unchanged pipeline, 7 items, 4 non-AI categories) — v1.1
- ✓ Deduplication enhanced with three-signal framework (same-announcement test, source authority, completeness scoring) — v1.1
- ✓ Multi-query search strategy expanded from 3 to 5 angles (primary-source + analysis/implications) — v1.1
- ✓ DESIGN.md documenting 5 architectural decisions in ADR format with cross-boundary contract view — v1.1
- ✓ DESIGN.md connects design choices to TLDR's hiring needs via 4-row evidence table — v1.1

### Active

(None — project complete as portfolio submission)

### Out of Scope

- Backend server or API — this is a Claude Code skill, not a web app
- UI/frontend — output is markdown, invoked from Claude Code CLI
- External API integrations (HubSpot, Sponsy, etc.) — designed for but not implemented in demo
- Automated publishing — output is a draft for human editing
- Multi-newsletter generation — one topic per invocation
- Offline mode — skill relies on live web search for current content

## Context

- **Portfolio context:** This is a job application submission for TLDR's first Applied AI engineer role. The hiring manager will evaluate architecture, composability, domain understanding, and documentation quality.
- **TLDR domain:** Largest tech newsletter network (7M+ subscribers). Written by builders for builders. Tone is informed, concise, peer-to-peer — not journalistic, not hype.
- **Prior experience:** Builder has previously created a voice-capture workflow for manuscript editing (Bravesmith project), demonstrating transferable skill in matching and generating with a specific voice.
- **Job posting emphasis:** Modular Claude Skills, composable primitives, non-technical user enablement, clean abstractions, and documentation. The role connects AI to core systems and creates reusable building blocks.
- **Success criteria from job posting:** Skills library that ships, non-technical users building things, autonomous agents in production, reproducible development environment.
- **Current state:** Shipped v1.1 with 1,278 LOC markdown. Tech stack: Claude Code SKILL.md + composable primitives. 2 example outputs (AI agents, developer tools). Full documentation chain (README → DESIGN.md → skills/*.md).

## Constraints

- **Deliverable format:** Claude Code SKILL.md + composable sub-skills — not a traditional application
- **Portability:** Use Claude's native capabilities (web search, structured output) over external dependencies
- **Quality bar:** Production-quality — no placeholders, TODOs, or rough edges. Every file should be polished enough for a hiring manager to read.
- **Scope:** Single skill with clear composable architecture, not a full skills library

## Key Decisions

| Decision | Rationale | Outcome |
|----------|-----------|---------|
| Separate DESIGN.md from README | README stays clean/scannable for usage; DESIGN.md shows architectural thinking for evaluators who want depth | ✓ Good — DESIGN.md at 67 lines, README stays focused |
| Primitives designed for cross-domain reuse | Proves composable thinking — the #1 priority for this portfolio piece | ✓ Good — developer tools briefing proves domain-agnostic pipeline |
| Support both web search and user-provided URLs | Makes research primitive more flexible and demonstrates thoughtful interface design | ✓ Good — dual input paths documented in contracts |
| TLDR voice matching without referencing Bravesmith | Voice capture is a transferable skill, but the demo should stand alone | ✓ Good — voice.md stands alone as shared reference |
| Named type contracts (ResearchItem, TLDRItem, BriefingDocument) | Makes data flow traceable without reading implementation; proves systems thinking | ✓ Good — full traceability chain verified |
| Three-signal dedup as ordered decision tree | Claude follows sequential rules better than weighted scoring | ✓ Good — structured 5a/5b/5c framework in research.md |
| ASCII contract view over Mermaid diagrams | Renders in any markdown viewer without tooling; universal compatibility | ✓ Good — works in GitHub, VS Code, plain text |
| 4-phase v1.1 structure (contracts → research → demo → DESIGN.md) | Each phase builds on prior: contracts enable traceability, research enables demo, demo enables DESIGN.md evidence | ✓ Good — linear dependency chain executed cleanly |

---
*Last updated: 2026-03-14 after v1.1 milestone*
