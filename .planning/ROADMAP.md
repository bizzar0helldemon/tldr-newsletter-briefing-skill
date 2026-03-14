# Roadmap: TLDR Newsletter Briefing Skill

## Overview

This roadmap delivers a composable Claude Code SKILL.md that automates newsletter briefing research and drafting in TLDR's signature style. The build progresses from architecture design through each primitive (research, summarize, format), then assembles the orchestrator, and finishes with portfolio-quality documentation and example output. Each phase delivers a coherent, verifiable capability that the next phase depends on.

## Phases

**Phase Numbering:**
- Integer phases (1, 2, 3): Planned milestone work
- Decimal phases (2.1, 2.2): Urgent insertions (marked with INSERTED)

Decimal phases appear between their surrounding integers in numeric order.

- [x] **Phase 1: Skill Architecture** - Design composable structure, file scaffolding, and primitive boundaries ✓ 2026-03-13
- [x] **Phase 2: Research Primitive** - Web search and URL ingestion producing structured research data ✓ 2026-03-13
- [x] **Phase 3: Summarize Primitive** - Transform research into TLDR-voiced newsletter items ✓ 2026-03-13
- [x] **Phase 4: Format and Orchestrate** - Assemble output and wire the full pipeline ✓ 2026-03-13
- [x] **Phase 5: Documentation and Polish** - README, example output, and portfolio-quality finish ✓ 2026-03-13

## Phase Details

### Phase 1: Skill Architecture
**Goal**: The project has a clear composable structure with defined primitive boundaries and data contracts
**Depends on**: Nothing (first phase)
**Requirements**: ARCH-01, ARCH-02, ARCH-03
**Success Criteria** (what must be TRUE):
  1. SKILL.md exists with valid YAML frontmatter (name, description, tools fields)
  2. `skills/` directory contains research.md, summarize.md, and format.md files with defined input/output contracts
  3. SKILL.md body is under 500 lines with substantive instructions pushed to reference files
  4. Each primitive file defines what it accepts and what it produces, independent of the others
**Plans:** 2 plans

Plans:
- [x] 01-01: Project scaffolding and SKILL.md frontmatter
- [x] 01-02: Primitive file structure and data contracts

### Phase 2: Research Primitive
**Goal**: Users can trigger topic research that produces structured, source-backed data from the web
**Depends on**: Phase 1
**Requirements**: RSRC-01, RSRC-02, RSRC-03
**Success Criteria** (what must be TRUE):
  1. User can provide a topic and audience and receive structured research items sourced from real web results
  2. User can provide URLs directly and have those articles ingested into the same structured format
  3. Each research item includes title, source URL, date, key facts, and significance — not prose paragraphs
**Plans:** 2 plans

Plans:
- [x] 02-01: Web search research logic and structured output
- [x] 02-02: URL ingestion and unified output contract

### Phase 3: Summarize Primitive
**Goal**: Research items are transformed into TLDR-authentic newsletter entries with correct voice and structure
**Depends on**: Phase 2
**Requirements**: SUMM-01, SUMM-02, SUMM-03
**Success Criteria** (what must be TRUE):
  1. Each item has a punchy headline, 1-2 sentence summary, 2-4 key detail bullets, and a single-sentence TLDR line
  2. Tone reads as informed, concise, peer-to-peer — indistinguishable from a real TLDR newsletter item when read alongside one
  3. Each item is assigned to a TLDR-style category (Big Tech & Startups, AI, Programming, Science, Misc)
**Plans:** 1 plan

Plans:
- [x] 03-01-PLAN.md — Complete summarization workflow with few-shot examples, category decision tree, and Quick Links handling

### Phase 4: Format and Orchestrate
**Goal**: The full pipeline is invocable as a single skill and produces a complete, categorized briefing
**Depends on**: Phase 3
**Requirements**: OUTP-01, OUTP-02
**Success Criteria** (what must be TRUE):
  1. A single skill invocation with topic + audience produces a 5-8 item briefing in clean markdown
  2. Items are grouped by category with consistent headers, separators, and structure
  3. The SKILL.md orchestrator correctly sequences research, summarize, and format primitives end-to-end
**Plans:** 2 plans

Plans:
- [x] 04-01-PLAN.md — Format primitive Instructions section with category grouping and dual-format rendering
- [x] 04-02-PLAN.md — SKILL.md orchestrator data-flow annotations, completion summary, and output directory setup

### Phase 5: Documentation and Polish
**Goal**: A hiring manager can understand the project's value, architecture, and quality within 60 seconds of opening the README
**Depends on**: Phase 4
**Requirements**: DOCS-01, DOCS-02
**Success Criteria** (what must be TRUE):
  1. README clearly communicates what the skill does, how to use it, and how the architecture is composable — scannable in under 60 seconds
  2. Example output in `examples/` demonstrates the skill on a real topic with items that match authentic TLDR voice and format
  3. No placeholder text, TODOs, or rough edges exist anywhere in the project
**Plans:** 2 plans

Plans:
- [x] 05-01-PLAN.md — README creation and project root cleanup (move PROJECT_SPEC.md, update .gitignore)
- [x] 05-02-PLAN.md — Example briefing generation, full-project polish sweep, and final human verification

## Progress

**Execution Order:**
Phases execute in numeric order: 1 → 2 → 3 → 4 → 5

| Phase | Plans Complete | Status | Completed |
|-------|----------------|--------|-----------|
| 1. Skill Architecture | 2/2 | Complete | 2026-03-13 |
| 2. Research Primitive | 2/2 | Complete | 2026-03-13 |
| 3. Summarize Primitive | 1/1 | Complete | 2026-03-13 |
| 4. Format and Orchestrate | 2/2 | Complete | 2026-03-13 |
| 5. Documentation and Polish | 2/2 | Complete | 2026-03-13 |
