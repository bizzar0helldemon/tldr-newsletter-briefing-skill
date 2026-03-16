# Newsletter Briefing Skill

A Claude skill that automates research and drafting of newsletter briefings
inspired by TLDR's concise, builder-to-builder style. Give it a topic and a target
audience, and it produces a categorized, publication-ready markdown draft. Built from
three composable primitives that can be reused independently across different workflows.

## Quick Start (CLI)

1. Add this project to Claude Code:
   ```
   claude --add-dir /path/to/TLDR_Demo_Skill
   ```

2. Ask Claude to generate a briefing:
   ```
   Create a newsletter briefing on AI agents for software engineers
   ```

3. Find the output in `output/ai-agents-briefing.md`, ready for editorial review.

You can also provide specific URLs to include:
```
Create a briefing on AI agents, include https://example.com/article
```

## Quick Start (Desktop)

1. Download `dist/newsletter-briefing.zip` from this project.
2. Open [claude.ai](https://claude.ai), go to **Customize > Skills**, upload the ZIP.
3. Ask: "Create a newsletter briefing about AI agents"

The briefing appears as an Artifact you can copy, download, or edit.
For detailed setup, see [SETUP.md](SETUP.md).

## Architecture

Built from three composable primitives, each independently reusable.
The orchestrator ([SKILL.md](SKILL.md)) wires them into a single pipeline:

```
Topic + Audience --> [ Research ] --> [ Summarize ] --> [ Format ] --> Briefing
                     research.md     summarize.md      format.md

Output routing:
  CLI     --> output/{slug}-briefing.md
  Desktop --> Artifact (viewable, copyable side panel)
```

| Primitive | Input | Output | Reuse Potential |
|-----------|-------|--------|-----------------|
| **Research** | Topic, optional URLs | Structured items with sources, dates, key facts | Competitive analysis, sponsor research, market scanning |
| **Summarize** | Any structured data | TLDR-style entries with headline, summary, bullets | Meeting notes, report digests, Slack thread summaries |
| **Format** | Categorized entries | Clean markdown document with sections and metadata | Any categorized content: changelogs, team updates, digests |

For architectural decisions and design rationale, see [DESIGN.md](DESIGN.md).

Each primitive lives in `skills/` with its own input/output contract. A shared
[voice guide](skills/voice.md) keeps tone consistent across any composition.

## Example Output

**CLI:** [examples/ai-agents-briefing.md](examples/ai-agents-briefing.md) -- generated via Claude Code.

**Desktop:** [examples/desktop-ai-agents-briefing.md](examples/desktop-ai-agents-briefing.md) -- generated via Claude Desktop, same primitives, no code changes.

Here is what the format looks like:

```
### OpenAI Launches Built-In Agent SDK for Python Developers

OpenAI released a lightweight SDK that lets developers build multi-step AI agents
with tool use and handoff patterns baked in.

- SDK supports structured tool definitions and automatic retries
- Agent handoff protocol enables multi-agent coordination
- Open-sourced under MIT license with async-first design

**TLDR:** OpenAI is making it dramatically easier to build production AI agents
with a new open-source SDK.
```

## Beyond Newsletters

The primitives in this project are not newsletter-specific. Each one maps to
workflows that a team like TLDR already runs:

- **Research** can power sponsor research, pulling structured competitive data
  on prospective advertisers from public sources.
- **Summarize** can condense Slack threads, meeting transcripts, or internal
  docs into scannable digests for async teams.
- **Format** can assemble any categorized content into consistent documents,
  from weekly team updates to content calendars.

Small pieces that combine into capabilities the builder didn't anticipate.

## About

**Stephen Harrow** -- AI Integrationist. Builds Claude Skills, composable AI
workflows, and full-stack applications. Works with Claude Code daily

- GitHub: [bizzar0helldemon](https://github.com/bizzar0helldemon)
- LinkedIn: [steve-harrow](https://www.linkedin.com/in/steve-harrow-324088383/)

Built as a demonstration for the TLDR Applied AI Engineer role -- the exact
kind of composable, non-technical-friendly tooling the position calls for.
