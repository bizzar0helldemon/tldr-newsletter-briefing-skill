# TLDR Newsletter Briefing Skill -- Demo Project

## CRITICAL CONTEXT

This project is a **job application portfolio piece** for the Senior Software Engineer, Applied AI role at TLDR Tech. It will be submitted alongside a resume and cover letter. **Quality, polish, and demonstration of skill matter more than feature count.** This is not a hobby project -- treat it as if the hiring manager will read every file.

**Job posting summary:** TLDR (7M+ subscriber tech newsletter network, 24-person team) is hiring their FIRST Applied AI engineer to build Claude Skills, internal AI tooling, and composable workflows that empower non-technical teammates. The role connects AI to core systems like HubSpot, Google Drive, Slack, and Sponsy.

**What this demo needs to prove:**
1. I can design and build modular Claude Skills (SKILL.md architecture)
2. I think in composable systems -- small pieces that combine into powerful capabilities
3. I build for non-technical users, not just engineers
4. I ship clean, documented, production-quality work
5. I already understand TLDR's domain and workflow

---

## What We're Building

A **Newsletter Briefing Skill** -- a Claude Code SKILL.md that automates the research and drafting phase of a TLDR-style tech newsletter briefing.

### Core Workflow
1. User provides a **topic** and **target audience** (e.g., "AI agents" for "software engineers")
2. The skill researches and curates the most relevant recent developments on that topic
3. It generates a structured briefing in TLDR's signature style: concise, scannable, written by builders for builders
4. Output is a ready-to-edit draft that a non-technical editor could refine and publish

### Design Principles
- **Composable:** The skill should be built from smaller primitives (research, summarization, formatting) that could be reused or recombined
- **Non-technical friendly:** A marketing or editorial teammate should be able to invoke this and get useful output without understanding the internals
- **TLDR-authentic:** Study TLDR's actual newsletter format and voice. Match it. Don't guess -- reference real examples.
- **Well-documented:** README, inline comments where non-obvious, clear usage instructions. The hiring manager should understand the architecture in 60 seconds.

---

## TLDR Newsletter Style Reference

TLDR newsletters follow a consistent format:
- **Headline** -- punchy, informative, no clickbait
- **1-2 sentence summary** -- the "so what" for a busy tech professional
- **Key details** -- 2-4 bullet points with the essential facts
- **"TLDR"** -- a single-sentence bottom line
- **Tone:** Informed, concise, peer-to-peer (not journalistic, not hype). Written by people who build things for people who build things.

Example categories: Big Tech & Startups, Science & Futuristic Technology, Programming/Frameworks/Libraries, Miscellaneous, Quick Links

---

## Project Structure (Suggested)

```
TLDR_Demo_Skill/
  CLAUDE.md          -- This file (project context)
  README.md          -- Public-facing docs (what a hiring manager reads first)
  SKILL.md           -- The actual Claude Skill definition
  skills/            -- Composable sub-skills / primitives
    research.md      -- Topic research primitive
    summarize.md     -- TLDR-style summarization primitive
    format.md        -- Output formatting primitive
    voice.md         -- Shared voice and style guidelines
  output/            -- Runtime-generated briefings (gitignored)
  examples/          -- Example outputs showing the skill in action
    ai-agents-briefing.md
  .gitignore
```

---

## Technical Notes

- This is a **Claude Code SKILL.md project** -- not a traditional app. The deliverable is a skill definition + composable primitives, not a server or UI.
- Use Claude's native capabilities (web search, structured output) rather than external dependencies where possible. Keep it portable.
- If the skill needs to reference external tools or APIs, design the interface cleanly so it's obvious how those connections would be made in production.

---

## Quality Bar

Before this ships:
- [x] README is clean enough to be the first thing a hiring manager reads
- [x] SKILL.md runs and produces useful output
- [x] Example output demonstrates real value, not lorem ipsum
- [x] Architecture is clearly composable -- primitives are visible and reusable
- [x] Code/config has no placeholder text, TODOs, or rough edges
- [x] Everything is formatted consistently and professionally

---

## About the Builder

**Stephen Harrow** -- AI Integrationist. Builds Claude Skills, composable AI workflows, and full-stack applications daily. 23 projects across 9 domains. This skill is a demonstration of the exact work TLDR is hiring for.

- Email: srco10@gmail.com
- GitHub: https://github.com/bizzar0helldemon
- LinkedIn: https://www.linkedin.com/in/steve-harrow-324088383/
