# Stack Research

**Domain:** Claude Code SKILL.md — Newsletter Briefing Automation
**Researched:** 2026-03-13
**Confidence:** HIGH

## Key Insight: This Is Not a Traditional Software Stack

This project is a **Claude Code Skill**, not a traditional application. There is no runtime, no server, no package.json, no database. The "stack" is a set of markdown files, optional scripts, and Claude's built-in capabilities. The entire deliverable is prompt architecture — SKILL.md files that Claude loads and executes using its native tools.

This distinction is critical: the quality bar is about **information architecture, prompt engineering, and composable skill design**, not library selection.

---

## Recommended Stack

### Core Technologies

| Technology | Version | Purpose | Why Recommended |
|------------|---------|---------|-----------------|
| Claude Code SKILL.md | Agent Skills 2.0 (current) | Skill definition format | The only format. YAML frontmatter + markdown body. Follows the [Agent Skills open standard](https://agentskills.io). Supported across Claude Code, Claude.ai, and the API. | HIGH |
| Claude Code Subagents | Built-in (current) | Isolated execution contexts for research/formatting primitives | `context: fork` runs skills in isolated contexts with their own token budgets. Essential for composability — each primitive gets clean context. | HIGH |
| WebSearch (built-in tool) | web_search_20260209 | Real-time topic research | Claude's native web search with dynamic filtering (Opus 4.6 / Sonnet 4.6). No external API needed. Returns structured results Claude can process inline. | HIGH |
| WebFetch (built-in tool) | Current | Fetch and process specific URLs | Fetches URL content, converts HTML to markdown, processes with a fast model. Used when skill receives specific article URLs to summarize. | HIGH |
| Markdown | N/A | Output format | TLDR briefings are text-first. Markdown is the natural output format — renders everywhere, easy to edit, no dependencies. | HIGH |

### Supporting Primitives (Composable Sub-Skills)

| Primitive | Implementation | Purpose | When to Use |
|-----------|---------------|---------|-------------|
| Research primitive | `skills/research/SKILL.md` | Topic discovery via WebSearch | First phase of every briefing — discovers recent developments on the given topic |
| Summarize primitive | `skills/summarize/SKILL.md` | TLDR-style item summarization | Converts raw research into TLDR-formatted items (headline, summary, bullets, TLDR line) |
| Format primitive | `skills/format/SKILL.md` | Final briefing assembly | Assembles individual items into a complete briefing with sections, categories, and consistent styling |

### Development Tools

| Tool | Purpose | Notes |
|------|---------|-------|
| Claude Code CLI | Development and testing environment | Invoke skills with `/skill-name`, test with real topics, iterate on prompts |
| Git | Version control | Standard. The `.claude/skills/` directory is committed to the repo |
| `$ARGUMENTS` substitution | Dynamic input to skills | Built-in string substitution — `$ARGUMENTS`, `$0`, `$1` etc. for topic, audience, URL args |
| `!`command`` injection | Dynamic context injection | Shell commands run before skill content is sent to Claude. Useful for injecting date, git info, etc. |

---

## Architecture Decision: Flat Skills vs. Subagent Composition

### Recommended: Flat skills with `context: fork` for research

**Rationale:** The briefing workflow has three sequential phases (research, summarize, format) where each benefits from clean context. The research phase especially benefits from `context: fork` because web search results are verbose and would pollute the main conversation.

```
Main SKILL.md (orchestrator)
  ├── Research phase: context: fork, agent: Explore (or general-purpose)
  │   └── Uses WebSearch to find 8-12 recent developments
  ├── Summarize phase: inline (needs research results in context)
  │   └── Converts each finding into TLDR-style item
  └── Format phase: inline (needs summaries in context)
      └── Assembles final briefing from items
```

**Why not all subagents:** Subagents return summaries, not full context. The summarize and format phases need the raw content from earlier phases. Only research benefits from isolation.

**Confidence:** HIGH — This maps directly to the documented `context: fork` pattern and the Explore agent's read-only research design.

---

## Installation

```bash
# No packages to install. This is a SKILL.md project.

# Project structure setup:
mkdir -p .claude/skills/newsletter-briefing
mkdir -p .claude/skills/newsletter-briefing/examples
mkdir -p skills/research
mkdir -p skills/summarize
mkdir -p skills/format
```

The main skill lives at `.claude/skills/newsletter-briefing/SKILL.md` for project-level availability, or `~/.claude/skills/newsletter-briefing/SKILL.md` for personal use across projects.

Sub-primitives can live alongside as separate skills in `.claude/skills/` or be referenced as supporting files within the main skill directory.

---

## Alternatives Considered

| Recommended | Alternative | When to Use Alternative |
|-------------|-------------|-------------------------|
| Built-in WebSearch | External search API (SerpAPI, Brave, Tavily) via MCP | If deploying outside Claude Code where WebSearch isn't available. For this demo, WebSearch is native and zero-config. |
| Flat SKILL.md primitives | Python/Node scripts for research | If you need deterministic processing (e.g., RSS parsing, API calls to specific sources). For this demo, Claude's native capabilities are the point. |
| `context: fork` subagent | Full custom subagent in `.claude/agents/` | If research needs persistent memory across sessions or specific MCP server access. Overkill for a single-session briefing workflow. |
| Markdown output | HTML/PDF generation | If the output needs to be directly publishable. Markdown is the right choice for an editable draft that feeds into an editorial pipeline. |
| Single monolithic SKILL.md | Composable primitives | Never for this project. Composability is explicitly what the job posting demands and what the demo needs to prove. |

## What NOT to Use

| Avoid | Why | Use Instead |
|-------|-----|-------------|
| External dependencies (npm, pip packages) | This is a SKILL.md project, not an application. Adding runtime dependencies defeats the purpose and reduces portability. | Claude's built-in tools (WebSearch, WebFetch, Read, Write) |
| LangChain / LlamaIndex / agent frameworks | Unnecessary abstraction layer. Claude Code IS the agent framework. Wrapping it in another framework adds complexity and obscures the skill architecture. | Native Claude Code skills and subagents |
| Custom MCP servers | Overengineered for a portfolio demo. MCP servers are for production integrations (HubSpot, Slack, Sponsy). The demo should show you understand the interface without building one. | Document MCP integration points in the architecture, but use built-in tools for the demo |
| `disable-model-invocation: true` on sub-primitives | The research/summarize/format primitives should be auto-discoverable by Claude for maximum composability. Locking them to manual invocation defeats the composable design. | Default invocation (both user and model can invoke) |
| Deeply nested file references | Claude may partially read files referenced from other referenced files (documented limitation). Keep references one level deep from SKILL.md. | Flat reference structure: SKILL.md -> reference files directly |
| Windows-style paths in skills | Documented anti-pattern. Breaks on Unix systems. | Forward slashes only: `skills/research/SKILL.md` not `skills\research\SKILL.md` |

---

## Stack Patterns by Variant

**If building for Claude Code (this demo):**
- Use SKILL.md with YAML frontmatter
- Use built-in WebSearch and WebFetch
- Use `context: fork` for research isolation
- Output as markdown files

**If building for Claude.ai (future extension):**
- Same SKILL.md format works directly (cross-platform per Agent Skills spec)
- WebSearch available on all plans
- No subagent support — skill runs inline only

**If building for Claude API (production integration):**
- Same SKILL.md format via Skills API
- Use `web_search_20260209` tool type in API requests
- Could add MCP servers for HubSpot/Slack/Google Drive integration
- Would need to handle tool orchestration in application code

**If adding real-time data sources later:**
- Add MCP servers for RSS feeds, Twitter/X API, Hacker News API
- Reference with fully qualified tool names: `ServerName:tool_name`
- Define inline in subagent `mcpServers` field to scope to research phase only

---

## Version Compatibility

| Component | Compatible With | Notes |
|-----------|-----------------|-------|
| SKILL.md format | Claude Code 2.1+ | Agent Skills 2.0 with `context: fork`, `agent` field, dynamic injection |
| WebSearch tool | Claude Opus 4.6, Sonnet 4.6 | Dynamic filtering requires these model versions. Older models get basic search. |
| `context: fork` | Claude Code 2.1+ | Earlier versions don't support subagent execution from skills |
| `$ARGUMENTS` substitution | Claude Code 2.0+ | Positional args (`$0`, `$1`) available in current version |
| `!`command`` injection | Claude Code 2.1+ | Shell preprocessing before skill content is sent to Claude |
| Progressive disclosure | All versions | File references from SKILL.md work in all Claude Code versions |

---

## SKILL.md Constraints to Respect

| Constraint | Value | Source |
|------------|-------|--------|
| SKILL.md body | Under 500 lines | Official best practices — split into supporting files if exceeded |
| `name` field | Max 64 chars, lowercase + hyphens only | Frontmatter validation rules |
| `description` field | Max 1024 chars, no XML tags | Frontmatter validation rules |
| Skill description budget | 2% of context window (~16K chars fallback) | All skill descriptions loaded into context at startup |
| File reference depth | 1 level from SKILL.md | Deeper nesting causes partial reads |
| Reserved words in name | No "anthropic" or "claude" | Frontmatter validation rules |

---

## Sources

- [Claude Code Skills Documentation](https://code.claude.com/docs/en/skills) — Complete SKILL.md format, frontmatter reference, advanced patterns (HIGH confidence)
- [Skill Authoring Best Practices](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices) — Progressive disclosure, conciseness, anti-patterns, evaluation (HIGH confidence)
- [Claude Code Subagents Documentation](https://code.claude.com/docs/en/sub-agents) — Subagent creation, `context: fork`, built-in agents, tool restrictions (HIGH confidence)
- [Anthropic Skills Repository](https://github.com/anthropics/skills) — Official skill examples and patterns (HIGH confidence)
- [Claude Web Search Tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-search-tool) — WebSearch tool capabilities and version (MEDIUM confidence — version from search results)
- [Claude Agent Skills Deep Dive](https://leehanchung.github.io/blogs/2025/10/26/claude-skills-deep-dive/) — Architecture analysis, prompt expansion model (MEDIUM confidence — community source)

---
*Stack research for: Claude Code SKILL.md Newsletter Briefing Automation*
*Researched: 2026-03-13*
