# Architecture Research

**Domain:** Composable Claude Code Skills / Newsletter Briefing Automation
**Researched:** 2026-03-13
**Confidence:** HIGH

## Standard Architecture

### System Overview

```
┌─────────────────────────────────────────────────────────────────┐
│                    Orchestration Layer                           │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │              SKILL.md (Main Entrypoint)                  │    │
│  │   Accepts: topic, audience, optional params              │    │
│  │   Orchestrates primitives in sequence                    │    │
│  │   Returns: formatted newsletter briefing                 │    │
│  └────────┬──────────────────┬───────────────┬─────────────┘    │
│           │                  │               │                  │
├───────────┴──────────────────┴───────────────┴──────────────────┤
│                    Primitive Layer                               │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐          │
│  │   Research    │  │  Summarize   │  │    Format    │          │
│  │  Primitive    │  │  Primitive   │  │  Primitive   │          │
│  │              │  │              │  │              │          │
│  │ skills/      │  │ skills/      │  │ skills/      │          │
│  │ research.md  │  │ summarize.md │  │ format.md    │          │
│  └──────┬───────┘  └──────┬───────┘  └──────┬───────┘          │
│         │                 │                 │                   │
├─────────┴─────────────────┴─────────────────┴───────────────────┤
│                    Tool / Capability Layer                       │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐       │
│  │WebSearch │  │ WebFetch │  │   Read   │  │  Write   │       │
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘       │
└─────────────────────────────────────────────────────────────────┘
```

### Component Responsibilities

| Component | Responsibility | Communicates With |
|-----------|----------------|-------------------|
| **SKILL.md** (Orchestrator) | Accepts user input (topic + audience), sequences the three primitives, handles error cases, returns final output | All three primitives (sequentially) |
| **skills/research.md** (Research Primitive) | Discovers recent developments on a topic via web search; returns structured data (not prose) | WebSearch, WebFetch tools; outputs to Summarize |
| **skills/summarize.md** (Summarize Primitive) | Transforms structured research data into TLDR-style item summaries with headline, hook, bullets, and bottom-line | Receives from Research (or any structured source); outputs to Format |
| **skills/format.md** (Format Primitive) | Assembles individual summaries into a complete newsletter briefing with categories, headers, and separators | Receives from Summarize; outputs final markdown via Write |

## Recommended Project Structure

```
TLDR_Demo_Skill/
├── SKILL.md                    # Main orchestrator skill (user-facing entrypoint)
├── CLAUDE.md                   # Project context and instructions
├── README.md                   # Portfolio-facing documentation
├── PROJECT_SPEC.md             # Internal spec (already exists)
├── skills/                     # Composable primitives directory
│   ├── research.md             # Research primitive
│   ├── summarize.md            # Summarization primitive
│   └── format.md               # Formatting primitive
├── examples/                   # Generated example outputs
│   └── ai-agents-briefing.md   # Real example briefing
└── .gitignore
```

### Structure Rationale

- **SKILL.md at root:** Claude Code discovers skills by SKILL.md location. The root-level SKILL.md is the user-facing orchestrator that coordinates everything. This is what someone invokes with `/newsletter-briefing` (or whatever the skill name becomes).
- **skills/ directory for primitives:** These are NOT separate Claude Code skills (they lack their own SKILL.md + directory structure). They are **reference files** that the main SKILL.md reads and follows as procedural instructions. This is the correct pattern — the orchestrator reads `skills/research.md` when it needs research instructions, `skills/summarize.md` for summarization rules, and `skills/format.md` for formatting templates. This achieves composability without the overhead of separate skill directories.
- **examples/ for portfolio proof:** Real generated output that demonstrates the skill works. The hiring manager can read this without running anything.

## Architectural Patterns

### Pattern 1: Single-Skill Orchestrator with Reference Primitives

**What:** One SKILL.md entrypoint that reads procedural instruction files (the "primitives") from bundled reference files. The orchestrator contains the workflow sequence; each reference file contains domain-specific instructions for one phase of the pipeline.

**When to use:** When building a multi-step workflow where the steps are logically distinct but always invoked together as a pipeline. This is the right pattern for this project.

**Trade-offs:**
- Pro: Simple — one skill to invoke, no inter-skill coordination complexity
- Pro: Primitives are genuinely reusable — another SKILL.md could read `skills/research.md` for a completely different workflow
- Pro: Progressive disclosure — Claude only loads each reference file when that phase begins
- Con: Primitives cannot be independently invoked as slash commands (they are reference files, not standalone skills)

**How it works in practice:**
```
SKILL.md says:
  "1. Read skills/research.md and follow its instructions for topic: $ARGUMENTS[0]"
  "2. Read skills/summarize.md and apply its rules to the research output"
  "3. Read skills/format.md and assemble the final briefing"
```

This is the pattern recommended by Anthropic's official docs: keep SKILL.md as the overview/navigation layer, and push detailed instructions into separate files that Claude reads on demand.

### Pattern 2: Structured Intermediate Data Between Phases

**What:** Each primitive outputs data in a defined structure that the next primitive consumes. Research outputs a structured list of items (not prose). Summarize consumes that list and outputs formatted summaries. Format consumes summaries and outputs the final briefing.

**When to use:** Always, for composable pipelines. Defined interfaces between phases are what make primitives genuinely reusable.

**Trade-offs:**
- Pro: Any primitive can be swapped or reused — as long as it produces the expected structure
- Pro: Makes the "composability story" concrete and visible to evaluators
- Con: Requires explicitly defining the data contract between phases

**Data contracts for this project:**

Research output (consumed by Summarize):
```
For each item:
  - title: descriptive headline
  - source: URL or publication name
  - date: when published/announced
  - key_facts: 3-5 bullet points of raw facts
  - significance: why this matters (1 sentence)
```

Summarize output (consumed by Format):
```
For each item:
  - headline: punchy, informative (TLDR style)
  - hook: 1-2 sentence "so what" summary
  - bullets: 2-4 key detail bullets
  - tldr: single-sentence bottom line
  - category: Big Tech | Programming | Science | Misc
```

### Pattern 3: User-Provided URL Ingestion as Research Bypass

**What:** The research primitive should accept both "discover via web search" and "here are specific URLs to process" modes. When users provide URLs, the primitive fetches and extracts key facts from those sources instead of searching.

**When to use:** When the skill needs to handle both discovery mode (find what's new on topic X) and curation mode (summarize these specific articles).

**Trade-offs:**
- Pro: Dramatically increases utility — editors can paste in their own sources
- Pro: Demonstrates the primitive's reusability beyond search-only workflows
- Con: Slightly more complex research primitive

## Data Flow

### Primary Flow (Topic Discovery Mode)

```
User provides: topic + audience
    │
    ▼
SKILL.md (Orchestrator)
    │
    ├─── Reads skills/research.md
    │    │
    │    ├─── WebSearch: "[topic] latest news 2026"
    │    ├─── WebSearch: "[topic] announcements releases 2026"
    │    ├─── WebFetch: top results for details
    │    │
    │    └─── Output: structured research items (5-8 items)
    │
    ├─── Reads skills/summarize.md
    │    │
    │    ├─── Applies TLDR voice rules to each item
    │    ├─── Generates: headline, hook, bullets, TLDR line
    │    ├─── Assigns category per item
    │    │
    │    └─── Output: TLDR-formatted item summaries
    │
    └─── Reads skills/format.md
         │
         ├─── Groups items by category
         ├─── Adds section headers and separators
         ├─── Adds briefing header (date, topic, audience)
         ├─── Appends Quick Links section
         │
         └─── Output: complete newsletter briefing (markdown)
              │
              ▼
         Written to examples/ or displayed to user
```

### Alternative Flow (User-Provided URLs Mode)

```
User provides: URLs + audience
    │
    ▼
SKILL.md (Orchestrator)
    │
    ├─── Reads skills/research.md
    │    │
    │    ├─── WebFetch: each provided URL
    │    ├─── Extracts key facts from each source
    │    │
    │    └─── Output: structured research items
    │
    ├─── (same summarize phase)
    └─── (same format phase)
```

### Key Data Flows

1. **Research → Summarize boundary:** Structured item list with raw facts. This is the critical interface — it must be well-defined enough that Summarize works whether Research found items via search or the user provided URLs directly.
2. **Summarize → Format boundary:** TLDR-formatted items with category tags. Format does not need to understand the content; it only needs structure and metadata to assemble the final document.
3. **Audience parameter threading:** The audience (e.g., "software engineers") flows from the orchestrator through all three phases. Research uses it to filter relevance. Summarize uses it to calibrate technical depth. Format uses it for the briefing header.

## Scaling Considerations

| Scale | Architecture Adjustments |
|-------|--------------------------|
| Single briefing (demo) | Current architecture — sequential primitive execution, all in one conversation turn |
| Multiple briefings per session | No changes needed — skill is stateless, can be re-invoked with different topics |
| Team deployment at TLDR | Move primitives into proper skill directories (each with SKILL.md) so they appear as independent slash commands. Add `context: fork` for parallel research across topics |
| Production newsletter pipeline | Integrate with external systems (Sponsy, Google Drive) via MCP tools. Research primitive gains access to internal source lists. Format primitive gains newsletter-specific templates per TLDR vertical |

### Scaling Priorities

1. **First evolution:** Convert reference-file primitives into standalone skills (each in its own directory with SKILL.md) when independent invocation is needed. This is a file-reorganization task, not an architectural change.
2. **Second evolution:** Add MCP tool integrations for TLDR's actual systems. The clean primitive boundaries mean each integration touches only one primitive (e.g., Sponsy integration only modifies the research primitive).

## Anti-Patterns

### Anti-Pattern 1: Monolithic Skill

**What people do:** Put all instructions — research, summarization, formatting — in a single SKILL.md with no separation.
**Why it's wrong:** Destroys composability (the #1 thing being evaluated). Cannot reuse any piece independently. Hits the 500-line SKILL.md limit. Loads everything into context even when only one phase is relevant.
**Do this instead:** Orchestrator SKILL.md that reads separate primitive files on demand.

### Anti-Pattern 2: Separate Skills Without Data Contracts

**What people do:** Create three independent skills that each work in isolation but have no defined interface between them.
**Why it's wrong:** "Composable" means the pieces actually connect. Without defined data structures flowing between phases, a human must manually copy-paste output from one skill into another. That is not composability — it is three unrelated tools.
**Do this instead:** Define explicit data structures at each boundary (see Pattern 2 above). The orchestrator manages the handoffs.

### Anti-Pattern 3: Over-Engineering with Subagents

**What people do:** Use `context: fork` to spawn each primitive as a separate subagent, adding complexity to demonstrate technical sophistication.
**Why it's wrong:** Subagents lose conversation context. For a sequential pipeline where each phase needs the prior phase's output, subagents add latency and complexity without benefit. The hiring manager sees unnecessary complexity, not skill.
**Do this instead:** Sequential execution within a single conversation context. The orchestrator reads each primitive file and executes its instructions in turn. Simple, fast, debuggable.

### Anti-Pattern 4: Prose-Based Primitive Output

**What people do:** Have the research phase output narrative paragraphs that the summarize phase must parse.
**Why it's wrong:** Unreliable parsing between phases. The summarize primitive cannot reliably extract structured facts from free-form prose. Breaks the composability contract.
**Do this instead:** Research outputs structured data (defined fields per item). Summarize transforms structure to structure. Format assembles structure into prose. Prose only appears at the final output stage.

## Integration Points

### External Services (Current)

| Service | Integration Pattern | Notes |
|---------|---------------------|-------|
| Web Search | Native Claude tool (WebSearch) | Used by research primitive for topic discovery |
| Web Fetch | Native Claude tool (WebFetch) | Used by research primitive for URL content extraction |

### External Services (Production Extension Points)

| Service | Integration Pattern | Notes |
|---------|---------------------|-------|
| Google Drive | MCP tool | Format primitive writes briefing directly to shared doc |
| Slack | MCP tool | Orchestrator posts completed briefing to editorial channel |
| Sponsy | MCP tool / API | Research primitive pulls sponsor-relevant topics |
| HubSpot | MCP tool | Track briefing generation metrics, audience engagement |

### Internal Boundaries

| Boundary | Communication | Notes |
|----------|---------------|-------|
| Orchestrator → Research | Read file + execute instructions in context | Orchestrator reads `skills/research.md`, passes topic and audience as context |
| Research → Summarize | Structured data in conversation context | No file I/O — data flows through the conversation as structured items |
| Summarize → Format | Structured data in conversation context | Same pattern — formatted items with category tags flow through context |
| Format → Output | Write tool | Final briefing written to file or displayed inline |

## Build Order

Based on dependencies between components, the recommended build sequence is:

### Phase 1: Research Primitive (`skills/research.md`)
**Why first:** Everything downstream depends on having structured research data. Cannot test summarization without real input. This is also the most technically interesting primitive (web search + extraction).
**Delivers:** A working research file that, when followed by Claude, produces structured item data from a topic query.

### Phase 2: Summarize Primitive (`skills/summarize.md`)
**Why second:** Depends on research output structure being defined (Phase 1). Can be tested with Phase 1 output. This is where the TLDR voice and editorial quality live — the most brand-critical component.
**Delivers:** TLDR-style summaries from structured research items.

### Phase 3: Format Primitive (`skills/format.md`)
**Why third:** Depends on summarize output structure being defined (Phase 2). Largely mechanical — grouping, headers, separators. Lower risk than the first two phases.
**Delivers:** Complete newsletter briefing assembly from summarized items.

### Phase 4: SKILL.md Orchestrator
**Why fourth:** Depends on all three primitives existing. The orchestrator is thin — it sequences the primitives and handles user input parsing. Building it last means the primitive interfaces are already proven.
**Delivers:** Single invocable skill that chains all three primitives.

### Phase 5: Example Output + README
**Why last:** Requires the full pipeline to be working. Generate a real briefing (AI agents topic) to prove the skill works. README documents the architecture that is already built and tested.
**Delivers:** Portfolio-ready documentation and proof of function.

## Sources

- [Extend Claude with skills — Claude Code Docs](https://code.claude.com/docs/en/skills) (HIGH confidence — official documentation)
- [Skill authoring best practices — Claude API Docs](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices) (HIGH confidence — official documentation)
- [Agent Skills overview — Claude API Docs](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview) (HIGH confidence — official documentation)
- [Claude Agent Skills: A First Principles Deep Dive](https://leehanchung.github.io/blogs/2025/10/26/claude-skills-deep-dive/) (MEDIUM confidence — detailed third-party analysis)
- [Equipping agents for the real world with Agent Skills — Anthropic](https://claude.com/blog/equipping-agents-for-the-real-world-with-agent-skills) (HIGH confidence — Anthropic engineering blog)

---
*Architecture research for: Composable Claude Code Skills / Newsletter Briefing Automation*
*Researched: 2026-03-13*
