# Technology Stack: v2.0 Claude Desktop Adaptation

**Project:** TLDR Newsletter Briefing Skill -- Claude Desktop Adaptation
**Researched:** 2026-03-14
**Overall confidence:** HIGH

## Executive Decision

v2.0 adds **zero new runtime dependencies**. The adaptation is structural (ZIP packaging) and presentational (Artifact output), not technological. The existing markdown primitives transfer directly into Claude Desktop's Skills system via ZIP upload. Same SKILL.md, same frontmatter, same sub-file references.

This is the composability proof: same primitives, different delivery surface, minimal orchestrator changes.

## Recommended Stack

### Core Platform

| Technology | Version | Purpose | Why |
|------------|---------|---------|-----|
| Claude.ai Skills (Web UI) | Current (2026) | Desktop delivery surface for non-technical users | claude.ai supports custom Skills via ZIP upload. Same SKILL.md standard as Claude Code. No installation, browser-based, accessible to non-technical TLDR teammates. |
| Claude Code (CLI) | Current | Existing delivery surface for developers | v1.0-v1.1 platform. Continues working alongside Desktop. No changes needed. |
| Agent Skills Standard | agentskills.io | Shared skill format across platforms | Open standard adopted by Claude Code, claude.ai, and other tools. SKILL.md + YAML frontmatter is the portable format. |

### Skill Packaging

| Component | Format | Purpose | Why |
|-----------|--------|---------|-----|
| SKILL.md | Markdown with YAML frontmatter | Orchestrator + entrypoint | Required by Agent Skills standard. Same file works in both CLI and Desktop. |
| skills/*.md | Plain markdown | Composable primitives | Referenced by relative path from SKILL.md. Included in ZIP package. |
| newsletter-briefing.zip | ZIP archive | Desktop upload package | claude.ai requires skills as ZIP with folder at root containing SKILL.md. |

### Claude Desktop Capabilities Used

| Capability | Purpose | Availability | Confidence |
|------------|---------|-------------|------------|
| Custom Skills (ZIP upload) | Host the newsletter briefing skill | All plans (Customize > Skills) | HIGH |
| Web search | Powers the research primitive | Paid plans (Pro/Max/Team/Enterprise); user must enable | HIGH |
| Code execution | Required for Skills to function | Must be enabled in Settings > Capabilities | HIGH |
| Artifacts | Output delivery (replaces filesystem Write) | All plans | HIGH |
| WebFetch equivalent | URL ingestion for user-provided links | Uncertain -- Desktop may use native web browsing | LOW |

### No External Dependencies

The skill uses only Claude's built-in capabilities: WebSearch, WebFetch (or equivalent), Read (within skill package), and Write/Artifacts. No APIs, packages, servers, or build tools.

## What Changes from v1.0/v1.1

| Aspect | Claude Code (v1.0/v1.1) | Claude Desktop (v2.0) | Impact |
|--------|--------------------------|------------------------|--------|
| Skill storage | `.claude/skills/` directory or project root | ZIP uploaded via Customize > Skills | Package as ZIP -- same files, different delivery |
| Invocation | `/newsletter-briefing` or description match | Description match only (no slash commands) | No file change -- description quality is critical |
| Output | `Write` to `output/{slug}-briefing.md` | Artifact (viewable, copyable, downloadable) | Small change in SKILL.md output section |
| Tool pre-approval | `allowed-tools` in frontmatter | Same frontmatter mechanism | No change expected |
| Primitives | `skills/*.md` via relative path | Same, within ZIP package | No change |
| Data contracts | ResearchItem, TLDRItem, BriefingDocument | Same contracts | No change |

### Critical Constraint: WebFetch Availability

The research primitive uses WebFetch for two purposes:
1. Ingesting user-provided URLs (Step 2)
2. Enriching search candidates with thin snippets (Step 4)

WebFetch is documented as a Claude Code tool. Its availability in Desktop skill sandboxes is uncertain. Claude Desktop has native web browsing that likely covers the same functionality, but the exact tool name and behavior need validation.

**Mitigation:** Test during Phase 1 (validation). If WebFetch is unavailable, the research primitive's instructions can be reworded to "read this URL" rather than "use WebFetch" -- Claude's web capabilities should handle the same task.

**Confidence:** LOW for exact tool behavior, HIGH for functional equivalence existing.

## Plan Requirements

| Feature | Free | Pro ($20/mo) | Team ($30/user/mo) |
|---------|------|-------------|-------------------|
| Custom Skills upload | Yes | Yes | Yes |
| Code execution | Yes | Yes | Yes |
| Web search | Limited | Full | Full |
| Artifacts | Yes | Yes | Yes |
| Skill sharing | No | No | Yes (org-wide) |

**Recommendation:** Pro plan minimum for reliable web search. For TLDR team deployment where multiple editors share the skill, Team plan enables organization-wide skill provisioning.

## Installation

### For Claude Code (existing -- unchanged)

```bash
# Clone the repo and add to Claude Code
claude --add-dir /path/to/TLDR_Demo_Skill
# Or place in personal skills
cp -r TLDR_Demo_Skill ~/.claude/skills/newsletter-briefing
```

### For Claude Desktop (new)

```
1. Package the skill: zip -r newsletter-briefing.zip newsletter-briefing/
   (where newsletter-briefing/ contains SKILL.md and skills/)
2. Go to claude.ai
3. Open Customize > Skills
4. Click "+" > "Upload a skill"
5. Upload newsletter-briefing.zip
6. Enable code execution in Settings > Capabilities
7. Enable web search in Settings
8. Start a conversation: "Create a briefing about AI agents"
```

Detailed instructions will be in `desktop/SETUP_GUIDE.md`.

## Alternatives Considered

| Decision | Chosen | Alternative | Why Not |
|----------|--------|-------------|---------|
| Desktop delivery | Skills ZIP upload | Claude Projects (knowledge files + instructions) | Projects require rewriting the orchestrator. Skills use the same SKILL.md. Projects use RAG which may not load all primitives. |
| Output format | Artifact (markdown) | HTML artifact | Markdown is editable. HTML adds complexity for no gain in newsletter drafts. |
| Packaging | Manual ZIP | Build script | Over-engineering. The ZIP is 5 files. A script adds a dependency for a 10-second manual task. |
| Skill distribution | Upload instructions in SETUP_GUIDE.md | Publish to claude.com/connectors | Not available for individual developers. Document manual upload. |
| Primitive format | Keep as .md | Convert to .txt for "guaranteed" upload | Skills read files from ZIP, not from project knowledge. .md works fine in ZIP packages. |

## What NOT to Use

| Technology | Why Avoid |
|------------|-----------|
| Claude Projects (for skill delivery) | Different knowledge model (RAG), requires rewriting orchestrator, does not prove composability |
| MCP server integration | Adds infrastructure complexity. The skill works with native capabilities. |
| Claude API / Agent SDK | This is a skill, not an application. |
| Custom UI or web app | Claude's conversation interface IS the UI for non-technical users. |
| Build tools / packaging systems | ZIP packaging is trivial. No build step needed. |

## Sources

### HIGH Confidence
- [How to create custom Skills - Claude Help Center](https://support.claude.com/en/articles/12512198-how-to-create-custom-skills) -- ZIP structure, upload process, frontmatter
- [Use Skills in Claude - Claude Help Center](https://support.claude.com/en/articles/12512180-use-skills-in-claude) -- Platform support, auto-invocation, code execution requirement
- [Extend Claude with skills - Claude Code Docs](https://code.claude.com/docs/en/skills) -- Full SKILL.md specification, Agent Skills standard, sub-file references
- [Enabling and using web search - Claude Help Center](https://support.claude.com/en/articles/10684626-enabling-and-using-web-search) -- Plan availability

### MEDIUM Confidence
- [What are artifacts? - Claude Help Center](https://support.claude.com/en/articles/9487310-what-are-artifacts-and-how-do-i-use-them) -- Artifact capabilities
- Direct analysis of existing codebase -- stack continuity assessment

### LOW Confidence (Needs Validation)
- WebFetch tool availability in Desktop skill sandbox
- Write tool behavior in Desktop skill sandbox (may route to Artifacts)

---
*Stack research for v2.0 milestone: Claude Desktop Adaptation*
*Researched: 2026-03-14*
