# Phase 1: Skill Architecture - Research

**Researched:** 2026-03-13
**Domain:** Claude Code SKILL.md architecture, composable skill design, data contract patterns
**Confidence:** HIGH

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions

#### SKILL.md structure
- Inline summaries + @file references: SKILL.md contains brief summaries of each primitive's role with @file references to load full instructions
- Frontmatter includes name, description, tools list, and defined input parameters (topic as required, audience as optional with default)
- Body is purely execution instructions for Claude — no user-facing usage section (description field covers that)
- TLDR voice/style guidelines live in a shared reference file (e.g., skills/voice.md) that summarize.md and format.md both reference

#### Primitive boundaries
- **Research -> Summarize handoff:** Research outputs lightly narrated items — structured data with title, source URL, date, brief factual summary (2-3 sentences), and key facts. No editorial voice applied yet.
- **Summarize -> Format handoff:** Summarize outputs individual TLDR items (headline, summary, detail bullets, TLDR line) each tagged with a category. Format handles grouping by category, ordering, and final document assembly.
- **Target volume:** 5-8 items per briefing — compact, focused, matching a single-topic newsletter section

### Claude's Discretion
- Whether URL ingestion lives in research.md or as a separate ingest.md primitive
- Exact YAML frontmatter field names and structure (beyond the decided fields)
- Internal organization of each primitive file
- How @file references are structured in the pipeline steps

### Deferred Ideas (OUT OF SCOPE)
None — discussion stayed within phase scope
</user_constraints>

## Summary

This phase designs the skeleton of a composable Claude Code Skill for newsletter briefing generation. The domain is well-understood: Claude Code's Agent Skills specification (open standard since December 2025) provides a clear file format with YAML frontmatter and markdown body, supporting files via directory structure, and reference linking via standard markdown links. The official docs are authoritative and current.

The key architectural challenge is designing clean data contracts between three primitives (research, summarize, format) while keeping SKILL.md under 500 lines and ensuring the pipeline is understandable to both Claude (execution) and a hiring manager (reading the code). The user has already locked the primitive boundaries and handoff formats, so this phase focuses on the exact file scaffolding, frontmatter structure, reference patterns, and contract documentation.

**Primary recommendation:** Use the standard Claude Code skill directory layout with SKILL.md as a thin orchestrator (pipeline steps with inline summaries and markdown links to primitive files), a shared `skills/voice.md` for tone consistency, and structured markdown sections within each primitive file defining its input contract, processing instructions, and output contract.

## Standard Stack

### Core

This project has no npm/pip dependencies. It is purely markdown-based Claude Skill files.

| Component | Format | Purpose | Why Standard |
|-----------|--------|---------|--------------|
| SKILL.md | YAML frontmatter + Markdown | Main skill entry point and orchestrator | Required by Agent Skills spec |
| skills/research.md | Markdown | Research primitive instructions | Progressive disclosure pattern from official docs |
| skills/summarize.md | Markdown | Summarization primitive instructions | Progressive disclosure pattern from official docs |
| skills/format.md | Markdown | Formatting primitive instructions | Progressive disclosure pattern from official docs |
| skills/voice.md | Markdown | Shared TLDR voice/style reference | User decision: single source of truth for tone |

### Supporting

| Component | Format | Purpose | When to Use |
|-----------|--------|---------|-------------|
| examples/ | Markdown | Example outputs | Later phases (Phase 5: Documentation) |
| .gitignore | Text | Git ignore rules | Standard project hygiene |

### Alternatives Considered

Not applicable. The user has locked the file structure. This is a markdown-only Claude Skill project with no library dependencies.

## Architecture Patterns

### Recommended Project Structure

```
TLDR_Demo_Skill/
  SKILL.md                   # Orchestrator: frontmatter + pipeline steps
  skills/
    research.md              # Primitive: topic research instructions
    summarize.md             # Primitive: TLDR-style summarization
    format.md                # Primitive: final document assembly
    voice.md                 # Shared: TLDR editorial voice reference
  examples/                  # Generated example outputs (later phases)
  CLAUDE.md                  # Project context (already exists)
  README.md                  # Public-facing documentation (later phases)
  PROJECT_SPEC.md            # Technical spec (already exists)
```

### Pattern 1: Thin Orchestrator with Progressive Disclosure

**What:** SKILL.md acts as a pipeline dispatcher. It contains the minimum needed to understand the flow, with detailed instructions deferred to reference files that Claude loads on-demand.

**When to use:** Always — this is the official best practice when skill content would exceed 500 lines.

**How it works in Claude Code:**
1. At startup, only `name` and `description` from SKILL.md frontmatter are loaded into context
2. When the skill is invoked, Claude reads the SKILL.md body
3. Claude follows markdown links to read referenced files only as needed
4. Referenced files (research.md, summarize.md, etc.) are read from the filesystem — zero context cost until accessed

**Example:**
```yaml
# Source: https://code.claude.com/docs/en/skills
---
name: newsletter-briefing
description: >
  Generates a TLDR-style newsletter briefing on a given topic.
  Use when asked to create a newsletter briefing, tech roundup,
  or curated summary of recent developments on a topic.
allowed-tools: WebSearch, WebFetch, Read, Write
---

# Newsletter Briefing Skill

Generate a TLDR-style newsletter briefing by running three steps in sequence.

## Inputs

- **Topic** (required): The subject to research (e.g., "AI agents", "Rust ecosystem")
- **Audience** (optional, default: "software engineers"): Who the briefing is for

## Pipeline

### Step 1: Research
Gather 5-8 recent, noteworthy developments on the topic.
See [skills/research.md](skills/research.md) for full instructions and output format.

### Step 2: Summarize
Transform research items into TLDR-style newsletter entries.
See [skills/summarize.md](skills/summarize.md) for voice guidelines and output format.

### Step 3: Format
Assemble summarized items into the final briefing document.
See [skills/format.md](skills/format.md) for category grouping and document structure.

## Output

Save the final briefing to `examples/{topic}-briefing.md`.
```

### Pattern 2: Contract-Driven Primitives

**What:** Each primitive file documents its input contract (what it expects), processing rules, and output contract (what it produces). This makes handoffs explicit and composability obvious.

**When to use:** For every primitive file in the `skills/` directory.

**Example structure for a primitive file:**
```markdown
# Research Primitive

## Input Contract
- **topic** (string, required): Subject to research
- **audience** (string, optional): Target reader context

## Instructions
[Processing rules for Claude]

## Output Contract
Return a structured list of 5-8 items. Each item contains:
- **title**: Headline of the development
- **source_url**: Link to the original source
- **date**: Publication date (YYYY-MM-DD)
- **summary**: 2-3 sentence factual summary (no editorial voice)
- **key_facts**: List of 2-4 essential bullet points
```

### Pattern 3: Shared Reference File

**What:** A single `voice.md` file that both summarize.md and format.md reference, keeping TLDR editorial voice consistent without duplication.

**When to use:** When multiple primitives need the same domain knowledge (locked user decision).

**Example reference pattern in a primitive:**
```markdown
## Voice & Style
Follow the guidelines in [skills/voice.md](skills/voice.md).
```

### Anti-Patterns to Avoid

- **Monolithic SKILL.md:** Putting all research, summarization, and formatting instructions in SKILL.md. Violates the 500-line limit and prevents progressive disclosure. Keep SKILL.md as thin orchestrator only.

- **Deeply nested references:** Having research.md reference a sub-file that references another sub-file. Official best practices explicitly warn against this — Claude may only partially read nested references using `head -100`. Keep all references one level deep from SKILL.md.

- **Verbose explanations in SKILL.md:** Claude already knows how to search the web and write summaries. Only add context Claude does not already have. Challenge each paragraph: "Does this justify its token cost?"

- **Windows-style paths:** Always use forward slashes (`skills/voice.md`), never backslashes. Official docs explicitly flag this.

- **Vague descriptions:** The `description` field is how Claude decides whether to activate the skill. "Helps with newsletters" is bad. "Generates a TLDR-style newsletter briefing on a given topic" is good. Write in third person.

- **User-facing usage instructions in body:** The user decided the body is purely execution instructions. The `description` field handles discoverability. Do not add "How to use this skill" sections in the markdown body.

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Skill format/structure | Custom config format or JSON schema | Standard YAML frontmatter + markdown per Agent Skills spec | Interoperable with Claude Code, Codex CLI, ChatGPT; recognized by tooling |
| File referencing | Custom import/include system | Standard markdown links `[name](path)` in SKILL.md | Claude Code natively follows markdown links to read referenced files |
| Input parameter passing | Custom argument parsing | `$ARGUMENTS` / `$0`, `$1` substitution variables | Built into Claude Code skill engine; handles positional and full argument strings |
| Dynamic context injection | Manual file reading instructions | `!`command`` syntax for shell preprocessing | Built-in; runs before Claude sees content; output replaces placeholder |

**Key insight:** Claude Code's skill system handles discovery, context loading, file referencing, and argument passing natively. The architecture task is about organizing markdown files and writing clear instructions — not building infrastructure.

## Common Pitfalls

### Pitfall 1: Description Field Undertriggering
**What goes wrong:** Claude never activates the skill because the description is too vague or too narrow.
**Why it happens:** The description is the ONLY thing loaded at startup for skill discovery. If it doesn't match what users say, the skill is invisible.
**How to avoid:** Write a "pushy" description that includes both what the skill does AND when to use it. Include synonym terms (newsletter, briefing, roundup, tech summary). Write in third person.
**Warning signs:** Having to always use `/newsletter-briefing` manually instead of Claude detecting intent.

### Pitfall 2: Overloading SKILL.md Body
**What goes wrong:** SKILL.md exceeds 500 lines, consuming excessive context tokens when loaded.
**Why it happens:** Putting detailed instructions for all three primitives inline instead of referencing separate files.
**How to avoid:** SKILL.md body should be under 100 lines for this project. It contains: inputs, 3 pipeline steps with one-line summaries and links, output instructions. Everything else goes in referenced files.
**Warning signs:** SKILL.md body exceeding 200 lines.

### Pitfall 3: Ambiguous Data Contracts
**What goes wrong:** Summarize primitive receives research output in an unexpected format and produces garbled results.
**Why it happens:** Input/output contracts between primitives are implied rather than explicit.
**How to avoid:** Each primitive file must have explicit "Input Contract" and "Output Contract" sections with field names, types, and examples. The planner should make these sections required deliverables.
**Warning signs:** Contract sections that say "structured data" without specifying fields.

### Pitfall 4: Duplicating Voice Guidelines
**What goes wrong:** Voice guidelines in summarize.md and format.md drift apart over time, producing inconsistent tone.
**Why it happens:** Copy-pasting voice guidelines into multiple files instead of using a shared reference.
**How to avoid:** Single `skills/voice.md` file referenced by both primitives (locked user decision). Primitives should say "Follow [skills/voice.md](skills/voice.md)" not repeat the guidelines.
**Warning signs:** Tone/style instructions appearing in more than one primitive file.

### Pitfall 5: Forgetting allowed-tools in Frontmatter
**What goes wrong:** Claude cannot perform web searches during the research step because WebSearch is not in the allowed tools.
**Why it happens:** Omitting the `allowed-tools` field, which means Claude must ask permission for each tool use.
**How to avoid:** Include `allowed-tools: WebSearch, WebFetch, Read, Write` in SKILL.md frontmatter to grant the tools needed for the full pipeline.
**Warning signs:** Claude repeatedly asking for tool permission during skill execution.

## Code Examples

Verified patterns from official sources:

### YAML Frontmatter (Validated Fields)

```yaml
# Source: https://code.claude.com/docs/en/skills (Frontmatter reference table)
---
name: newsletter-briefing
description: >
  Generates a TLDR-style newsletter briefing on a given topic. Use when
  asked to create a newsletter, tech briefing, roundup, or curated summary
  of recent developments. Researches current news, summarizes in TLDR's
  signature concise style, and formats into a publication-ready draft.
allowed-tools: WebSearch, WebFetch, Read, Write
---
```

**Field notes (from official docs):**
- `name`: max 64 chars, lowercase letters/numbers/hyphens only, no reserved words ("anthropic", "claude")
- `description`: max 1024 chars, non-empty, no XML tags, third person, include trigger contexts
- `allowed-tools`: grants tool access without per-use approval when skill is active
- All frontmatter fields are optional; only `description` is recommended

### Referencing Supporting Files

```markdown
# Source: https://code.claude.com/docs/en/skills (Add supporting files section)

## Additional resources

- For complete API details, see [reference.md](reference.md)
- For usage examples, see [examples.md](examples.md)
```

Claude reads referenced files on-demand from the filesystem using its Read tool. Files not accessed consume zero context tokens.

### Argument Substitution

```yaml
# Source: https://code.claude.com/docs/en/skills (Pass arguments to skills)
---
name: newsletter-briefing
description: Generate a TLDR-style newsletter briefing
---

Research and summarize recent developments on the topic: $ARGUMENTS[0]
Target audience: $ARGUMENTS[1]
```

When invoked as `/newsletter-briefing "AI agents" "software engineers"`, `$ARGUMENTS[0]` becomes "AI agents" and `$ARGUMENTS[1]` becomes "software engineers".

### Dynamic Context Injection (for future consideration)

```yaml
# Source: https://code.claude.com/docs/en/skills (Inject dynamic context section)
---
name: pr-summary
description: Summarize changes in a pull request
---

## Context
- Current date: !`date +%Y-%m-%d`

## Task
Research developments from the past week...
```

The `!`command`` syntax runs shell commands before Claude sees the content. Could be useful for injecting the current date into the research primitive.

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| `.claude/commands/` directory | `.claude/skills/<name>/SKILL.md` directory | 2025 | Skills add frontmatter, supporting files, invocation control. Old commands still work but skills are recommended. |
| Proprietary Claude format | Agent Skills open standard | December 2025 | Interoperable across Claude Code, Codex CLI, ChatGPT. Same SKILL.md format works everywhere. |
| All content in one file | Progressive disclosure via supporting files | 2025 | SKILL.md stays concise; detailed content loaded on-demand from referenced files |
| Manual tool permission | `allowed-tools` frontmatter field | 2025 | Skill can pre-authorize tools without per-use approval prompts |

**Current conventions (March 2026):**
- Skills placed in `.claude/skills/<name>/SKILL.md` for project scope, or `~/.claude/skills/<name>/SKILL.md` for personal scope
- For THIS project: SKILL.md at project root (matching CLAUDE.md's suggested structure and making it visible to a hiring manager). The `skills/` directory holds supporting primitive files, not nested skill directories.

## Discretion Recommendations

### URL Ingestion: Keep in research.md (Recommended)

**Recommendation:** URL ingestion should live within research.md, not as a separate primitive.

**Rationale:**
- The research primitive already handles web search and URL fetching as part of its core function
- A separate ingest.md would add a fourth pipeline step with minimal added composability — ingestion is inherently part of research
- The `allowed-tools: WebSearch, WebFetch` in SKILL.md frontmatter already grants the tools needed
- Keeping it in research.md maintains the clean 3-step pipeline the user designed
- If a future need arises (e.g., "summarize this specific URL without researching"), the summarize primitive can accept pre-structured data from any source — that composability already exists

### Frontmatter Field Names

**Recommendation:** Use these exact field names:
```yaml
---
name: newsletter-briefing
description: [pushy description with trigger contexts]
allowed-tools: WebSearch, WebFetch, Read, Write
---
```

**Rationale:**
- `name` and `description` are the only two validated fields per official spec
- `allowed-tools` grants WebSearch/WebFetch (for research), Read (for loading primitive files), Write (for saving output)
- Do NOT add custom fields like `inputs`, `parameters`, or `tools` — these are not part of the spec and will be ignored by Claude Code
- Input parameters (topic, audience) are handled via `$ARGUMENTS` substitution in the body, not frontmatter fields
- The user mentioned "tools list" and "input parameters" in frontmatter decisions — the correct implementation is `allowed-tools` for tools and `$ARGUMENTS` for inputs

### Internal Organization of Primitive Files

**Recommendation:** Each primitive file should follow this structure:
```markdown
# [Primitive Name]

## Purpose
One sentence describing this primitive's role in the pipeline.

## Input Contract
Explicit specification of expected input data structure.

## Instructions
Step-by-step processing rules for Claude.

## Output Contract
Explicit specification of output data structure with field names and example.
```

### @file Reference Structure in Pipeline Steps

**Recommendation:** Use standard markdown links with brief inline summaries:
```markdown
### Step 1: Research
Gather 5-8 recent developments on the topic using web search.
Full instructions: [skills/research.md](skills/research.md)
```

This matches the progressive disclosure pattern from official docs. Claude follows the markdown link and reads the file when it reaches that pipeline step.

## Open Questions

1. **SKILL.md placement: project root vs `.claude/skills/` directory**
   - What we know: Standard placement is `.claude/skills/<name>/SKILL.md`. But CLAUDE.md suggests `SKILL.md` at project root.
   - What's unclear: Both work in Claude Code. Root placement is more visible to a hiring manager browsing the repo. Directory placement follows convention.
   - Recommendation: Place at project root per CLAUDE.md's explicit suggestion. This is a demo project — visibility to the reviewer matters more than following convention for a production multi-skill setup. The `skills/` directory at root holds the primitive reference files.

2. **How Claude chains pipeline steps without code**
   - What we know: Claude reads SKILL.md, then follows instructions sequentially. There is no formal pipeline execution engine — Claude simply follows the markdown instructions step by step, reading referenced files as needed.
   - What's unclear: Whether Claude reliably carries forward the output from Step 1 into Step 2 within a single conversation turn, especially with 5-8 research items.
   - Recommendation: The SKILL.md instructions should explicitly tell Claude to "use the research results from Step 1 as input to Step 2" and "use the summarized items from Step 2 as input to Step 3." Explicit carry-forward instructions prevent context loss.

3. **Output format for intermediate data**
   - What we know: User decided on structured data with specific fields for each handoff. But since this runs in a single Claude conversation (not a programmatic pipeline), the "output" of each step is just text Claude generates.
   - What's unclear: Whether to instruct Claude to format intermediate outputs as YAML, JSON, markdown tables, or freeform structured markdown.
   - Recommendation: Use structured markdown (headers + bullet lists) for intermediate outputs. It is the most natural format for Claude to both produce and consume in a conversation flow. JSON/YAML would work but adds unnecessary formality for a single-conversation pipeline.

## Sources

### Primary (HIGH confidence)
- [Claude Code Skills Documentation](https://code.claude.com/docs/en/skills) - Full specification of SKILL.md format, frontmatter fields, file referencing, progressive disclosure, argument substitution, and invocation control
- [Skill Authoring Best Practices](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices) - Official Anthropic guidance on conciseness, progressive disclosure, naming, descriptions, anti-patterns, and workflow patterns
- [Anthropic Skills Repository](https://github.com/anthropics/skills) - Official example skills showing real directory structures and patterns

### Secondary (MEDIUM confidence)
- [Claude Agent Skills: A First Principles Deep Dive](https://leehanchung.github.io/blogs/2025/10/26/claude-skills-deep-dive/) - Community analysis of skills architecture
- [Composable Claude Code System Prompts](https://medium.com/nick-tune-tech-strategy-blog/composable-claude-code-system-prompts-4a39132e8196) - Patterns for breaking monolithic prompts into composable skill files
- [TLDR Newsletter Format Analysis](https://www.paved.com/blog/tldr-newsletter-curation/) - TLDR editorial format reference

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH - Official Claude Code docs are comprehensive and current; no libraries involved
- Architecture: HIGH - Progressive disclosure, frontmatter fields, and file referencing are well-documented with official examples
- Pitfalls: HIGH - Official best practices doc explicitly lists anti-patterns; 500-line limit, description quality, nested references all documented
- Data contracts: MEDIUM - Contract patterns are sound software engineering but not specifically documented in Claude Skills context; the single-conversation pipeline carry-forward behavior is based on general Claude behavior

**Research date:** 2026-03-13
**Valid until:** 2026-04-13 (stable domain — Agent Skills spec is an established open standard)
