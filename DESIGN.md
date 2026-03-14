# Architecture Decisions

This documents WHY the skill is structured the way it is. For what it does and how to use it, see [README.md](README.md).

## Data Flow Across Boundaries

```
research.md            summarize.md           format.md
Produces:              Consumes/Produces:     Consumes:
ResearchItem[]    -->  TLDRItem[]        -->  BriefingDocument

ResearchItem           TLDRItem               BriefingDocument
  title           -->    headline              (grouped by category)
  source_url      -->    source_url      -->   [Source](url) per item
  summary         -->    summary               summary paragraph
  key_facts       -->    details               bullet list
  date                 + tldr                 + TLDR line
                       + category         -->   H2 section headers
```

Each primitive's full contract is defined in its own file (`skills/*.md`). This view shows how fields align across boundaries.

## Decisions

### Decision 1: Composable Primitives Over Monolithic Skill

**Context:** Claude Skills can be built as single large files or decomposed into referenced primitives. A monolithic skill is simpler to author but harder to reuse, test in isolation, or extend without side effects.
**Decision:** Three reference-file primitives (research, summarize, format) orchestrated by a thin SKILL.md.
**Rationale:** Each primitive has a single responsibility and a defined contract. New workflows compose existing primitives without modifying them -- the developer-tools briefing reused the AI-agents pipeline with zero primitive changes (see `examples/`).
**Consequences:** Adding a new workflow means writing a new orchestrator, not a new skill. Tradeoff: readers must open multiple files to understand the full pipeline. The contract view above and SKILL.md's step-by-step structure mitigate this.

### Decision 2: Reference Files Over Subagent Spawning

**Context:** Claude can execute multi-step workflows by spawning subagents or by referencing instruction files that the main agent follows sequentially. Subagents offer parallelism but add execution complexity.
**Decision:** Reference files. SKILL.md points to each primitive with `[skills/research.md](skills/research.md)` and the agent follows instructions inline.
**Rationale:** Simpler execution model with predictable, deterministic behavior. Non-engineers can open any primitive file and read it as plain English instructions -- no runtime abstractions to understand.
**Consequences:** Primitives can be mixed into any skill via reference without code changes. Tradeoff: no parallel execution across primitives (see Decision 4).

### Decision 3: Structured Contracts Between Primitives

**Context:** Primitives could pass unstructured text (free-form markdown) or structured data (named types with required fields). Unstructured handoffs are flexible but fragile -- a downstream primitive cannot guarantee it received what it needs.
**Decision:** Named types (`ResearchItem`, `TLDRItem`) with required/optional field markers defined in each primitive's input and output contracts.
**Rationale:** Contracts make primitives pluggable. Any producer matching the `ResearchItem` contract can feed the summarize primitive -- it does not have to be this project's research primitive. Contracts also catch integration errors early: if a field is missing, the contract documents what went wrong.
**Consequences:** Adding fields requires updating contracts in both producer and consumer. This is deliberate friction -- it forces consideration of cross-boundary impact.

### Decision 4: Sequential Pipeline Over Parallel Execution

**Context:** Research, summarize, and format could run concurrently on item chunks, reducing total latency. This adds complexity in merging partial results and handling cross-item dependencies (like deduplication and category assignment).
**Decision:** Sequential pipeline where each stage completes fully before the next begins.
**Rationale:** Simpler mental model, deterministic output order, and easier debugging. Newsletter briefings process 5-8 items -- the latency difference between sequential and parallel execution is negligible at this scale.
**Consequences:** Larger batch sizes (50+ items) would benefit from parallelism. For newsletter-scale workloads, simplicity wins.

### Decision 5: Markdown Output, No External Dependencies

**Context:** Output could use APIs, databases, or specialized formats (JSON, HTML, PDF). Each adds dependencies the team must install, configure, and maintain.
**Decision:** Pure markdown output with no external dependencies. The skill uses only Claude's built-in tools (WebSearch, WebFetch, Read, Write).
**Rationale:** Markdown is portable, reviewable in any text editor, and version-controllable. Any team member can read and edit output without accounts, tooling, or training. Zero-dependency skills are easier to share, fork, and maintain on a small team.
**Consequences:** No structured querying or rich formatting. Newsletter content does not need either -- markdown is the native format for editorial workflows.

## Why This Architecture Fits TLDR

| Decision | Hiring Need | Evidence |
|----------|-------------|----------|
| Composable primitives | "Build composable skills for non-technical teammates" | `examples/developer-tools-briefing.md` reused the AI-agents pipeline with zero primitive changes -- same pattern scales to sponsor research, Slack digests, and team updates |
| Reference files | "Non-technical teammates can use and understand" | Each primitive is a readable markdown file with plain-English instructions, not code -- an editor or marketer can open `skills/summarize.md` and understand exactly what it does |
| Structured contracts | "Connect AI to HubSpot, Slack, Sponsy" | The contract pattern means any system producing `ResearchItem[]` plugs into the summarize/format pipeline -- swap the research source without touching downstream primitives |
| Markdown output | "24-person team, no dedicated engineers" | Output requires no tooling, accounts, or infrastructure to use -- open the file, edit, publish |
