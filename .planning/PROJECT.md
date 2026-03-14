# TLDR Newsletter Briefing Skill

## What This Is

A Claude Code SKILL.md that automates the research and drafting phase of a TLDR-style tech newsletter briefing. A user provides a topic and target audience (and optionally URLs to specific articles), and the skill produces a ready-to-edit markdown briefing with 5-8 items in TLDR's signature format. Built as a portfolio piece for TLDR's Senior Applied AI role, demonstrating composable systems thinking, domain understanding, and production-quality skill architecture.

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

### Active

- [ ] Structured data contracts documented between primitives (input/output specs)
- [ ] Cross-domain reusability explicitly demonstrated (examples of other workflows each primitive could power)
- [ ] Deduplication of overlapping stories about the same event
- [ ] Multi-query search strategy (search from multiple angles per topic)
- [ ] DESIGN.md documenting architectural rationale and composability philosophy
- [ ] Explicit connection between design choices and TLDR's hiring needs

### Out of Scope

- Backend server or API — this is a Claude Code skill, not a web app
- UI/frontend — output is markdown, invoked from Claude Code CLI
- External API integrations (HubSpot, Sponsy, etc.) — designed for but not implemented in demo
- Automated publishing — output is a draft for human editing
- Multi-newsletter generation — one topic per invocation

## Context

- **Portfolio context:** This is a job application submission for TLDR's first Applied AI engineer role. The hiring manager will evaluate architecture, composability, domain understanding, and documentation quality.
- **TLDR domain:** Largest tech newsletter network (7M+ subscribers). Written by builders for builders. Tone is informed, concise, peer-to-peer — not journalistic, not hype.
- **Prior experience:** Builder has previously created a voice-capture workflow for manuscript editing (Bravesmith project), demonstrating transferable skill in matching and generating with a specific voice.
- **Job posting emphasis:** Modular Claude Skills, composable primitives, non-technical user enablement, clean abstractions, and documentation. The role connects AI to core systems and creates reusable building blocks.
- **Success criteria from job posting:** Skills library that ships, non-technical users building things, autonomous agents in production, reproducible development environment.

## Constraints

- **Deliverable format:** Claude Code SKILL.md + composable sub-skills — not a traditional application
- **Portability:** Use Claude's native capabilities (web search, structured output) over external dependencies
- **Quality bar:** Production-quality — no placeholders, TODOs, or rough edges. Every file should be polished enough for a hiring manager to read.
- **Scope:** Single skill with clear composable architecture, not a full skills library

## Key Decisions

| Decision | Rationale | Outcome |
|----------|-----------|---------|
| Separate DESIGN.md from README | README stays clean/scannable for usage; DESIGN.md shows architectural thinking for evaluators who want depth | — Pending |
| Primitives designed for cross-domain reuse | Proves composable thinking — the #1 priority for this portfolio piece | — Pending |
| Support both web search and user-provided URLs | Makes research primitive more flexible and demonstrates thoughtful interface design | — Pending |
| TLDR voice matching without referencing Bravesmith | Voice capture is a transferable skill, but the demo should stand alone | — Pending |

## Current Milestone: v1.1 Architecture Depth and Documentation

**Goal:** Deepen the portfolio piece with explicit data contracts, cross-domain reuse demonstrations, research enhancements, and a DESIGN.md that connects architectural decisions to TLDR's hiring needs.

**Target features:**
- Structured data contracts between primitives
- Cross-domain reusability demonstrations
- Story deduplication and multi-query search
- DESIGN.md with architectural rationale
- Explicit TLDR hiring connection

---
*Last updated: 2026-03-13 after v1.1 milestone start*
