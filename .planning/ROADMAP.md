# Roadmap: TLDR Newsletter Briefing Skill

## Milestones

- ✅ **v1.0 Core Skill** — Phases 1-5 (shipped 2026-03-13)
- ✅ **v1.1 Architecture Depth and Documentation** — Phases 6-9 (shipped 2026-03-14)
- 🚧 **v2.0 Claude Desktop Adaptation** — Phases 10-13 (in progress)

## Phases

<details>
<summary>✅ v1.0 Core Skill (Phases 1-5) — SHIPPED 2026-03-13</summary>

- [x] Phase 1: Skill Architecture (2/2 plans) — completed 2026-03-13
- [x] Phase 2: Research Primitive (2/2 plans) — completed 2026-03-13
- [x] Phase 3: Summarize Primitive (1/1 plan) — completed 2026-03-13
- [x] Phase 4: Format and Orchestrate (2/2 plans) — completed 2026-03-13
- [x] Phase 5: Documentation and Polish (2/2 plans) — completed 2026-03-13

</details>

<details>
<summary>✅ v1.1 Architecture Depth and Documentation (Phases 6-9) — SHIPPED 2026-03-14</summary>

- [x] Phase 6: Contracts and Invariants (1/1 plan) — completed 2026-03-13
- [x] Phase 7: Research Enhancement (1/1 plan) — completed 2026-03-14
- [x] Phase 8: Cross-Domain Validation (1/1 plan) — completed 2026-03-14
- [x] Phase 9: DESIGN.md Capstone (1/1 plan) — completed 2026-03-14

</details>

### 🚧 v2.0 Claude Desktop Adaptation (In Progress)

**Milestone Goal:** Port the newsletter briefing skill to Claude Desktop so non-technical TLDR teammates can genuinely use it — same primitives, new surface. The composability proof IS the minimal adaptation.

- [x] **Phase 10: Desktop Validation** — Upload existing skill to Desktop and verify end-to-end pipeline behavior (completed 2026-03-14)
- [x] **Phase 11: Output Adaptation** — Adapt output delivery for Artifact rendering with environment-aware routing (completed 2026-03-16)
- [x] **Phase 12: Non-Technical UX** — Setup guide and invocation tuning for non-technical Desktop users (completed 2026-03-16)
- [ ] **Phase 13: Documentation and Polish** — Desktop example, README update, DESIGN.md dual-surface note

## Phase Details

### Phase 10: Desktop Validation
**Goal**: The existing skill runs in Claude Desktop without code changes, confirming which tools and behaviors transfer as-is
**Depends on**: Nothing (first phase of v2.0; builds on shipped v1.1)
**Requirements**: PKG-01, PKG-02, PKG-03
**Success Criteria** (what must be TRUE):
  1. Existing skill files are packaged as a ZIP with correct wrapping folder structure (newsletter-briefing/SKILL.md + skills/)
  2. ZIP uploads successfully to Claude Desktop via Customize > Skills and skill activates with code execution enabled
  3. Full pipeline (research > summarize > format) runs end-to-end in Desktop, producing briefing output
  4. Tool availability is documented: which tools (WebSearch, WebFetch, Write) work, which need adaptation
**Plans**: 1 plan

Plans:
- [x] 10-01-PLAN.md — Package skill ZIP, upload to Desktop, validate full pipeline, write report (completed 2026-03-14)

### Phase 11: Output Adaptation
**Goal**: Users get briefing output as a viewable, copyable, downloadable Artifact in Desktop while CLI output remains unchanged
**Depends on**: Phase 10 (tool availability findings determine scope of changes)
**Requirements**: OUT-01, OUT-02, OUT-03
**Success Criteria** (what must be TRUE):
  1. Desktop users see the briefing as an Artifact document panel (not a wall of text in chat)
  2. Skill detects execution environment and routes output appropriately — filesystem Write for CLI, Artifact for Desktop
  3. TLDR-authentic format (headline, summary, bullets, TLDR line, category grouping) renders correctly in both CLI and Desktop output
**Plans**: 1 plan

Plans:
- [x] 11-01-PLAN.md — Dual-surface output routing (Artifact for Desktop, file-write for CLI) and ZIP re-package (completed 2026-03-16)

### Phase 12: Non-Technical UX
**Goal**: A non-technical TLDR teammate can install and use the skill from scratch without developer assistance
**Depends on**: Phase 11 (setup guide must document actual Artifact-based experience)
**Requirements**: UX-01, UX-02, UX-03, UX-04
**Success Criteria** (what must be TRUE):
  1. Typing a natural language request like "create a briefing about AI agents" triggers the skill automatically via description matching
  2. Web search prerequisite (Pro+ plan) is documented prominently so users understand requirements before first use
  3. Step-by-step setup guide walks a non-technical user from zero to working skill (download ZIP, enable code execution, enable web search, upload skill)
  4. Setup guide covers all prerequisites: code execution enabled, web search enabled, Pro+ plan requirement
**Plans**: 1 plan

Plans:
- [x] 12-01-PLAN.md — Optimize description for auto-invocation, create SETUP.md guide, rebuild ZIP (completed 2026-03-16)

### Phase 13: Documentation and Polish
**Goal**: Desktop support is proven with evidence, not claims — real example output, parallel README section, architecture documentation
**Depends on**: Phase 12 (documentation describes the completed, tested system)
**Requirements**: DOC-01, DOC-02, DOC-03
**Success Criteria** (what must be TRUE):
  1. A Desktop conversation example exists showing real end-to-end output from an actual Desktop session (not fabricated)
  2. README includes a Desktop section parallel to the existing CLI Quick Start, giving the hiring manager a clear dual-surface view
  3. DESIGN.md includes a dual-surface architecture note documenting how the same primitives serve both CLI and Desktop
**Plans**: 1 plan

Plans:
- [ ] 13-01-PLAN.md — Desktop example, README dual Quick Start, DESIGN.md Decision 6

## Progress

**Execution Order:**
Phases execute in numeric order: 10 > 11 > 12 > 13

| Phase | Milestone | Plans Complete | Status | Completed |
|-------|-----------|----------------|--------|-----------|
| 1. Skill Architecture | v1.0 | 2/2 | Complete | 2026-03-13 |
| 2. Research Primitive | v1.0 | 2/2 | Complete | 2026-03-13 |
| 3. Summarize Primitive | v1.0 | 1/1 | Complete | 2026-03-13 |
| 4. Format and Orchestrate | v1.0 | 2/2 | Complete | 2026-03-13 |
| 5. Documentation and Polish | v1.0 | 2/2 | Complete | 2026-03-13 |
| 6. Contracts and Invariants | v1.1 | 1/1 | Complete | 2026-03-13 |
| 7. Research Enhancement | v1.1 | 1/1 | Complete | 2026-03-14 |
| 8. Cross-Domain Validation | v1.1 | 1/1 | Complete | 2026-03-14 |
| 9. DESIGN.md Capstone | v1.1 | 1/1 | Complete | 2026-03-14 |
| 10. Desktop Validation | v2.0 | 1/1 | Complete | 2026-03-14 |
| 11. Output Adaptation | v2.0 | 1/1 | Complete | 2026-03-16 |
| 12. Non-Technical UX | v2.0 | 1/1 | Complete | 2026-03-16 |
| 13. Documentation and Polish | v2.0 | 0/1 | Not started | - |
