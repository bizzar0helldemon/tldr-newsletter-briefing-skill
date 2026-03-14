# Architecture Research: v2.0 Claude Desktop Adaptation

**Domain:** Adapting a Claude Code SKILL.md skill for Claude Desktop (claude.ai web) targeting non-technical users
**Researched:** 2026-03-14
**Focus:** How Claude Desktop integrates with the existing SKILL.md + skills/ architecture
**Confidence:** HIGH

## Executive Assessment

**The existing SKILL.md architecture transfers to Claude Desktop with minimal changes.** Claude.ai (the web app) now supports custom Skills via ZIP upload (Customize > Skills). The SKILL.md file with YAML frontmatter is the same entrypoint used in both Claude Code and Claude Desktop. The `skills/` sub-files are referenced identically. The primary adaptation is output delivery (Artifacts instead of filesystem writes) and description tuning for non-technical invocation.

This is the strongest possible outcome for the portfolio piece: the same skill works on both surfaces with the same entry file, proving the composability thesis without maintaining two codebases.

## Two Delivery Approaches Evaluated

### Approach A: Skills ZIP Upload (RECOMMENDED)

Claude.ai supports custom Skills via ZIP upload since late 2025. The user uploads a ZIP containing a folder with SKILL.md at root. Sub-files (skills/research.md, etc.) are included in the ZIP and referenced by relative path from SKILL.md.

**How it works:**
1. Package the existing project as a ZIP: `newsletter-briefing/SKILL.md` + `newsletter-briefing/skills/*.md`
2. User uploads via Customize > Skills on claude.ai
3. Claude auto-invokes the skill when the user's message matches the description
4. SKILL.md orchestrates the pipeline exactly as in Claude Code

**Advantages:**
- Same SKILL.md file, same primitives, same frontmatter
- Proven YAML frontmatter parsing (name, description, allowed-tools)
- Sub-file references work identically (`[skills/research.md](skills/research.md)`)
- No rewrite of orchestration logic
- Directly proves composability: one skill, two surfaces

**Constraints:**
- Requires code execution to be enabled (Settings > Capabilities)
- Web search availability depends on user's plan (Pro+ recommended)
- No `Write` tool for filesystem output; must use Artifacts

### Approach B: Projects with Knowledge Files (NOT RECOMMENDED)

Claude.ai Projects allow uploading documents as "project knowledge" and setting "project instructions" as a persistent system prompt. The primitives would become knowledge files and SKILL.md's logic would be rewritten as project instructions (plain text, no frontmatter).

**Why not:**
- Requires rewriting the orchestrator (project instructions do not parse YAML frontmatter)
- Knowledge files use RAG retrieval -- Claude may not load all primitives for every conversation
- No guaranteed tool availability declaration (no `allowed-tools` equivalent)
- Creates a maintenance fork: different orchestrator for each surface
- Does not prove composability -- proves you rewrote the skill for a different platform

**Verdict:** Approach A is superior on every dimension. The existing SKILL.md was already designed for the Agent Skills standard, which is the same standard claude.ai uses for custom skills.

**Confidence:** HIGH -- verified via [Claude Help Center: How to create custom Skills](https://support.claude.com/en/articles/12512198-how-to-create-custom-skills) and [Use Skills in Claude](https://support.claude.com/en/articles/12512180-use-skills-in-claude).

## Component Mapping: CLI to Desktop

### What Stays Identical

| Component | CLI Behavior | Desktop Behavior | Changes Needed |
|-----------|-------------|-----------------|----------------|
| `SKILL.md` (orchestrator) | Read from `.claude/skills/` or project dir | Read from uploaded ZIP | NONE -- same file |
| `skills/research.md` | Referenced via relative path | Referenced via relative path in ZIP | NONE |
| `skills/summarize.md` | Referenced via relative path | Referenced via relative path in ZIP | NONE |
| `skills/voice.md` | Referenced via relative path | Referenced via relative path in ZIP | NONE |
| Data contracts (ResearchItem, TLDRItem, BriefingDocument) | Structured markdown between primitives | Same structured markdown | NONE |
| Pipeline sequence (research -> summarize -> format) | Sequential, inline execution | Sequential, inline execution | NONE |

### What Changes

| Component | CLI Behavior | Desktop Behavior | Change Required |
|-----------|-------------|-----------------|-----------------|
| `skills/format.md` output step | Writes to `output/{slug}-briefing.md` via `Write` tool | Presents as Artifact for viewing/copying/downloading | SMALL -- one instruction change in format.md or SKILL.md |
| Invocation | `/newsletter-briefing` slash command or description match | Description match only (no slash commands in web) | NONE to file -- but description quality is critical |
| Post-completion summary | CLI-style status block | Conversational summary | SMALL -- tone adjustment in SKILL.md output section |
| `allowed-tools` | Pre-approves WebSearch, WebFetch, Read, Write | Pre-approves same tools; `Write` may produce Artifacts instead of files | VERIFY -- confirm tool behavior in Desktop sandbox |

### Desktop-Specific Capabilities

| Capability | Available | Notes |
|------------|-----------|-------|
| WebSearch | Yes (paid plans) | Claude's web search works in skill execution. User must have web search enabled. |
| WebFetch | Needs verification | WebFetch is a Claude Code tool. In Desktop, Claude may read URLs through its native web browsing. The research primitive should work but the exact tool name may differ. |
| Read (file access) | Within skill ZIP | Claude can read files included in the skill package |
| Write (filesystem) | Limited | Desktop skill sandbox may not write to user filesystem. Output goes to Artifacts. |
| Artifacts | Yes | Markdown artifacts render with full formatting. Perfect for BriefingDocument output. |
| Code execution | Yes (must be enabled) | Required for Skills to function in Desktop |

## Project Structure (v2.0)

```
TLDR_Demo_Skill/
  CLAUDE.md              -- Project context (unchanged)
  README.md              -- Updated: add Desktop usage section
  DESIGN.md              -- Updated: add dual-surface architecture note
  SKILL.md               -- Orchestrator (minor output adaptation)
  skills/
    research.md          -- Research primitive (unchanged)
    summarize.md         -- Summarize primitive (unchanged)
    format.md            -- Format primitive (minor: artifact output option)
    voice.md             -- Voice reference (unchanged)
  desktop/
    SETUP_GUIDE.md       -- NEW: step-by-step Desktop installation guide
  output/                -- CLI-only output directory (unchanged)
  examples/
    ai-agents-briefing.md           -- CLI example (unchanged)
    desktop-conversation.md         -- NEW: example Desktop interaction
  .gitignore             -- Updated: ignore ZIP packaging artifacts
```

**Key architectural decision: NO separate Desktop orchestrator.** The same SKILL.md works in both surfaces. The `desktop/` directory contains only setup documentation and packaging instructions -- not a fork of the skill logic.

### ZIP Package Structure

For Desktop upload, the skill is packaged as:

```
newsletter-briefing.zip
  newsletter-briefing/
    SKILL.md
    skills/
      research.md
      summarize.md
      format.md
      voice.md
```

This is a direct ZIP of the existing project structure (minus non-skill files like README, DESIGN.md, .planning/, etc.). The ZIP contains only what Claude needs to execute the skill.

## Data Flow Comparison

### CLI (existing -- unchanged)

```
User: "/newsletter-briefing AI agents" or natural language
    |
    v
SKILL.md activated (frontmatter parsed, tools pre-approved)
    |
    v
Claude reads skills/research.md --> WebSearch x5 + optional WebFetch
    |
    v
ResearchItem[] (5-8 items, structured markdown in conversation)
    |
    v
Claude reads skills/summarize.md + skills/voice.md
    |
    v
TLDRItem[] (headline, summary, details, tldr, category)
    |
    v
Claude reads skills/format.md
    |
    v
BriefingDocument --> Write to output/{slug}-briefing.md
    |
    v
CLI status summary to user
```

### Desktop (new)

```
User: "Create a briefing about AI agents" (natural language in web chat)
    |
    v
Claude matches request to skill description, activates skill
    |
    v
SKILL.md activated (same frontmatter, same tools)
    |
    v
Claude reads skills/research.md --> web search + URL reading
    |
    v
ResearchItem[] (same structure, inline in conversation)
    |
    v
Claude reads skills/summarize.md + skills/voice.md
    |
    v
TLDRItem[] (same structure)
    |
    v
Claude reads skills/format.md
    |
    v
BriefingDocument --> Presented as Artifact (viewable, copyable, downloadable)
    |
    v
Conversational summary to user
```

**The pipeline is identical.** Only the output delivery mechanism changes: filesystem write (CLI) vs. Artifact (Desktop). The data contracts, primitive references, and sequential flow are the same.

## Integration Points

### 1. SKILL.md Description -> Desktop Auto-Invocation

The `description` field in SKILL.md frontmatter is the primary integration point between the skill and Desktop's invocation system. Claude uses this description to decide when to activate the skill. Current description (194 chars):

> "Generates a TLDR-style newsletter briefing on a given topic. Use when asked to create a newsletter briefing, tech roundup, curated summary, or digest of recent developments."

This description must cover the semantic space of how non-technical users phrase requests. It already includes good trigger phrases ("newsletter briefing," "tech roundup," "curated summary," "digest"). May benefit from adding "Accepts a topic like 'AI agents'" for concreteness, if within 200-char limit.

### 2. allowed-tools -> Desktop Tool Availability

`allowed-tools: WebSearch, WebFetch, Read, Write` in frontmatter pre-approves these tools in Claude Code. In Desktop, the same mechanism should work (Skills use the same frontmatter standard), but tool availability may differ:
- **WebSearch:** Available on paid plans when user has web search enabled
- **WebFetch:** May not exist as a named tool in Desktop; Claude's web browsing may handle URL fetching natively
- **Read:** Works for files within the skill package
- **Write:** May route to Artifact creation rather than filesystem in Desktop

This is the highest-risk integration point. Needs validation during implementation.

### 3. Format Primitive -> Artifact Output

The format primitive's final instruction currently says: "Write the final briefing to `output/{slug}-briefing.md`."

For Desktop, this should become: "Present the final briefing as an Artifact" (or conditionally: "If filesystem write is available, write to output/. Otherwise, present as an Artifact.").

This is a one-line change in either SKILL.md (orchestrator) or skills/format.md (primitive). Placing the conditional in SKILL.md preserves format.md's surface-agnosticism.

### 4. ZIP Packaging -> Installation

The skill must be packageable as a ZIP for Desktop upload. This means:
- A packaging script or instructions in `desktop/SETUP_GUIDE.md`
- The ZIP must contain a folder (not loose files) with SKILL.md at root
- Only skill-execution files included (no README, DESIGN.md, .planning/, etc.)

## Architectural Patterns

### Pattern 1: Single Skill, Dual Surface

**What:** One SKILL.md + one set of primitives serves both Claude Code (CLI) and Claude Desktop (web).
**Why:** Proves composability. Shows the hiring manager that the same skill works for developers (CLI) and non-technical teammates (Desktop) without forking.
**Implementation:** The skill files are identical. Only the delivery mechanism (how the user installs it, how output is presented) differs. Installation differences live in documentation, not in the skill itself.

### Pattern 2: Conditional Output Routing

**What:** SKILL.md detects the execution environment and routes output accordingly.
**Why:** Users in CLI expect a file. Users in Desktop expect an Artifact. The skill should do the right thing without the user specifying.
**Implementation:** Add a conditional in SKILL.md's output section: "If you can write to the filesystem, write to output/{slug}-briefing.md. Always present the briefing as a well-formatted response or Artifact for the user to review."

### Pattern 3: Description-Driven Invocation

**What:** The SKILL.md description field is optimized for natural language matching across both surfaces.
**Why:** In Claude Code, users can use `/skill-name`. In Desktop, description matching is the only invocation mechanism. The description must cover how non-technical users naturally phrase requests.
**Implementation:** Test the description with varied prompts: "Create a briefing about X," "What's happening in X this week?", "Summarize recent news about X," "Tech roundup on X."

## Anti-Patterns to Avoid

### Anti-Pattern 1: Forking the Skill for Desktop

**What:** Creating a separate `desktop/SKILL.md` or `desktop/skills/*.md` with Desktop-specific instructions.
**Why bad:** Destroys the composability proof. Creates maintenance burden. Signals that the architecture is not actually portable.
**Instead:** One skill, two surfaces. Put surface-specific differences in the orchestrator's output section, not in separate files.

### Anti-Pattern 2: Rewriting as a Claude Project

**What:** Converting the skill into a Claude Project with project instructions and knowledge files instead of using the Skills ZIP upload.
**Why bad:** Projects use a fundamentally different knowledge model (RAG retrieval, project instructions as system prompt). Converting discards the SKILL.md architecture that the portfolio piece is built to demonstrate.
**Instead:** Use the Skills system. It was designed for exactly this use case.

### Anti-Pattern 3: Over-Documenting the Delta

**What:** Writing extensive documentation about "how Desktop differs from CLI" that makes the adaptation seem larger than it is.
**Why bad:** The whole point is that the adaptation is small. If you need 2000 words to explain the differences, the architecture is not portable enough.
**Instead:** The SETUP_GUIDE.md should be short (under 200 lines). The README update should be a brief new section. The skill files themselves should have minimal or zero changes.

## Build Order Recommendation

Based on dependency analysis:

1. **Verify SKILL.md works in Desktop** -- Upload existing skill as ZIP to claude.ai, test with a real prompt. This validates the core assumption before any changes. If it works as-is, the adaptation scope shrinks dramatically.

2. **Adapt output routing** -- If verification reveals the `Write` tool behaves differently in Desktop, add conditional output logic to SKILL.md's output section. Test Artifact generation.

3. **Tune description for non-technical invocation** -- Test with varied natural-language prompts to ensure the skill activates reliably. Adjust description if needed (within 200-char limit).

4. **Write SETUP_GUIDE.md** -- Step-by-step Desktop installation guide with ZIP packaging instructions. Target: a non-technical TLDR editor can follow this from scratch.

5. **Generate Desktop example output** -- Run the skill in Desktop and capture an example conversation for `examples/desktop-conversation.md`.

6. **Update README and DESIGN.md** -- Add Desktop usage section to README. Add dual-surface architecture note to DESIGN.md.

**Critical dependency:** Step 1 must happen first. If the skill does not work in Desktop at all (e.g., tool availability issues), the entire adaptation strategy changes.

## Confidence Assessment

| Area | Confidence | Reason |
|------|------------|--------|
| Skills ZIP upload works in claude.ai | HIGH | Verified via official Claude Help Center docs |
| Same SKILL.md works in both surfaces | HIGH | Agent Skills standard is shared; frontmatter is the same |
| Primitive files work as sub-file references in ZIP | HIGH | Official docs confirm ZIP structure with sub-files |
| WebSearch available in Desktop skills | MEDIUM | Web search is available in Desktop, but exact tool-name behavior in skill context needs validation |
| WebFetch available in Desktop skills | LOW | WebFetch is documented as a Claude Code tool; Desktop may use different URL-reading mechanism |
| Write tool behavior in Desktop | MEDIUM | Desktop skills may sandbox filesystem writes; output may route to Artifacts |
| Description-based auto-invocation | HIGH | Official docs describe this as the primary Desktop invocation mechanism |

## Sources

### HIGH Confidence
- [How to create custom Skills - Claude Help Center](https://support.claude.com/en/articles/12512198-how-to-create-custom-skills) -- ZIP structure, frontmatter, upload process
- [Use Skills in Claude - Claude Help Center](https://support.claude.com/en/articles/12512180-use-skills-in-claude) -- Platform support (claude.ai confirmed), auto-invocation, code execution requirement
- [Extend Claude with skills - Claude Code Docs](https://code.claude.com/docs/en/skills) -- Full SKILL.md specification, frontmatter reference, sub-file references, allowed-tools

### MEDIUM Confidence
- [Enabling and using web search - Claude Help Center](https://support.claude.com/en/articles/10684626-enabling-and-using-web-search) -- Web search availability by plan
- [What are artifacts? - Claude Help Center](https://support.claude.com/en/articles/9487310-what-are-artifacts-and-how-do-i-use-them) -- Artifact capabilities for output
- Direct analysis of existing codebase -- architecture portability assessment

### LOW Confidence (Needs Validation)
- WebFetch tool availability in Desktop skill sandbox -- not documented for Desktop
- Write tool behavior in Desktop skill sandbox -- may differ from CLI behavior
- Exact auto-invocation matching sensitivity for non-technical user phrases

---
*Architecture research for v2.0 milestone: Claude Desktop Adaptation*
*Researched: 2026-03-14*
