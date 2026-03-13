# Feature Research

**Domain:** Claude Code Skill for newsletter briefing automation (TLDR-style)
**Researched:** 2026-03-13
**Confidence:** MEDIUM — based on competitor analysis, TLDR editorial research, and Claude Skills documentation. No direct user testing.

## Feature Landscape

### Table Stakes (Users Expect These)

Features a newsletter briefing skill must have or it feels broken. These are non-negotiable for the demo.

| Feature | Why Expected | Complexity | Notes |
|---------|--------------|------------|-------|
| Web search-based topic research | A briefing without current sources is just an LLM hallucination exercise. The whole value prop is surfacing *real, recent* developments. | MEDIUM | Claude's native web search handles this. The skill needs to structure queries well and process results into usable data. |
| TLDR-authentic output format | The demo claims to produce TLDR-style briefings. If the format doesn't match (headline, 1-2 sentence summary, bullets, TLDR line), it fails at its stated goal. | LOW | This is prompt engineering — define the format precisely in the summarize primitive with examples. TLDR uses: punchy headline, "so what" summary, 2-4 key detail bullets, single-sentence bottom line. |
| Multiple items per briefing (5-8) | A single-item output isn't a "briefing" — it's a summary. Newsletter readers expect a scannable collection of items covering different angles on a topic. | MEDIUM | Requires the research phase to find enough distinct developments, and deduplication to avoid covering the same story twice. |
| Topic + audience as input | The minimum viable interface. A non-technical user should be able to say "AI agents for software engineers" and get useful output. | LOW | SKILL.md frontmatter handles invocation. Keep required inputs to just these two. |
| Clean markdown output | The output is meant for editorial review and potential publishing. Raw, unstructured text is unusable. | LOW | Format primitive handles this. Section headers, consistent spacing, clean markdown that renders well. |
| Composable primitive architecture | This is the *stated purpose* of the demo — proving composable systems thinking. If the skill is a monolith, it fails as a portfolio piece regardless of output quality. | MEDIUM | Three primitives (research, summarize, format) that each have clear inputs/outputs and could be used independently. This is table stakes *for the hiring evaluation*, not for newsletter tools generally. |
| Categorized items | TLDR organizes by category (Big Tech & Startups, Programming, Science, etc.). A flat uncategorized list misses the format. | LOW | Format primitive assigns categories. Can use TLDR's actual category taxonomy. |

### Differentiators (Competitive Advantage)

Features that would impress the hiring manager and set this apart from a naive "summarize the news" prompt.

| Feature | Value Proposition | Complexity | Notes |
|---------|-------------------|------------|-------|
| User-provided URL ingestion | Lets users supplement or replace web search with specific articles they've already found. This mirrors TLDR's actual workflow — curators bring sources, not just topics. Shows the research primitive has a flexible interface, not just a web-search wrapper. | MEDIUM | Research primitive accepts optional `urls` parameter. Fetches and parses each URL, merges with web search results. Demonstrates the primitive is a *research interface*, not a *search wrapper*. |
| Source quality signals | Include source URLs and publication dates with each briefing item. Editors need to verify claims and readers expect attribution. Shows production-awareness beyond "generate text." | LOW | Research primitive returns source metadata. Format primitive renders it. Low cost, high signal to evaluators. |
| Primitive reuse documentation | Explicitly document how each primitive could power other TLDR workflows: research for sponsor analysis, summarize for Slack digests, format for different newsletter verticals. This directly addresses what the job posting asks for. | LOW | README and DESIGN.md sections. No code needed — just clear, concrete examples of recomposition. The architecture *is* the demo. |
| Deduplication / overlap detection | When researching a topic, multiple sources often cover the same story. Surfacing 5 items about the same OpenAI announcement isn't a briefing — it's noise. Smart deduplication produces a diverse, scannable collection. | MEDIUM | Research or summarize primitive should detect when multiple search results cover the same underlying story and consolidate them into one item, noting multiple sources. |
| Configurable output parameters | Let users adjust item count, time window, and category preferences. Shows the skill is parameterized, not hardcoded — a sign of production thinking. | LOW | Optional parameters in SKILL.md with sensible defaults. `item_count: 5-8`, `time_window: "past week"`, etc. |
| Editorial tone calibration | The summarize primitive explicitly targets TLDR's "builder-to-builder" voice — informed, concise, peer-to-peer. Not journalistic, not hype. Including tone guidance and examples in the primitive makes it adaptable to other newsletter voices. | LOW | Baked into summarize.md with explicit voice guidelines and anti-patterns ("Don't write like a press release. Don't hype. Write like you're briefing a colleague."). |
| Progressive disclosure in skill architecture | Follow Claude Skills best practices: SKILL.md under 500 lines, supporting files for templates and examples, clear frontmatter for discovery. Shows the builder has read the official docs and understands the platform. | LOW | Structure the skill directory properly. SKILL.md is the entrypoint; primitives, templates, and examples are supporting files loaded as needed. |

### Anti-Features (Commonly Requested, Often Problematic)

Features that seem good but would hurt the demo. Deliberately NOT building these.

| Feature | Why Requested | Why Problematic | Alternative |
|---------|---------------|-----------------|-------------|
| Full newsletter generation (multiple topics) | "Why not generate the whole newsletter?" | Scope explosion. A single-topic briefing is a clean, demonstrable unit. Multi-topic means scheduling, editorial calendar, cross-topic dedup, and a 10x increase in complexity for marginal demo value. The portfolio piece needs to be tight, not sprawling. | Single-topic briefing that's excellent. The README notes this could orchestrate multiple invocations for a full newsletter. |
| Automated publishing / email sending | "Ship it directly to subscribers" | This is a Claude Code skill, not a SaaS product. Adding email delivery means API keys, authentication, formatting for email clients — none of which demonstrates AI skill architecture. It muddies the demo's message. | Output clean markdown. Note in docs that this could integrate with TLDR's publishing pipeline. |
| Persistent memory / learning from feedback | "Get better over time by learning preferences" | Requires state management, storage, and a feedback loop — all outside the scope of a stateless Claude Skill. Over-engineering for a demo. | Document how the primitives could accept preference parameters. Stateless but configurable. |
| Real-time / streaming output | "Show results as they come in" | Claude Skills produce complete outputs. Simulating streaming adds complexity without value. The hiring manager evaluates the architecture, not the UX polish of incremental rendering. | Complete output with clear section markers so it's scannable. |
| External API integrations (HubSpot, Sponsy, Slack) | "Show it connecting to TLDR's actual tools" | Without access to TLDR's systems, these would be mocked/faked. Fake integrations are worse than no integrations — they look like padding. | Design clean interfaces where integrations *would* connect. Document the integration points. Let the architecture speak. |
| Sentiment analysis / opinion scoring | "Rate whether coverage is positive or negative" | Adds AI complexity without serving the core use case. TLDR briefings report facts, not sentiment. This is a feature for a media monitoring tool, not a newsletter drafting skill. | Stick to factual summarization in TLDR's neutral-informative tone. |
| Web scraping / full article extraction | "Read the full text of every source" | Brittle (paywalls, anti-scraping), legally gray, and unnecessary. Web search snippets + Claude's summarization produce good briefings without full-text extraction. | Use web search results and optional user-provided URLs. If a user has access to a paywalled article, they can paste the URL. |

## Feature Dependencies

```
[Web Search Research]
    └──requires──> [Topic + Audience Input]
    └──feeds──> [Deduplication]
                    └──feeds──> [TLDR-Style Summarization]
                                    └──feeds──> [Category Assignment]
                                                    └──feeds──> [Markdown Formatting]
                                                                    └──produces──> [Final Briefing Output]

[User-Provided URLs] ──feeds──> [Web Search Research] (merged input)

[Editorial Tone Calibration] ──enhances──> [TLDR-Style Summarization]

[Configurable Parameters] ──enhances──> [Web Search Research] (time window, count)
                          ──enhances──> [Markdown Formatting] (item count, categories)
```

### Dependency Notes

- **Summarization requires Research:** The summarize primitive needs structured research data as input. Research must run first.
- **Formatting requires Summarization:** The format primitive assembles already-summarized items. It doesn't summarize raw data.
- **Deduplication sits between Research and Summarization:** After gathering sources but before summarizing, consolidate overlapping stories. This could live in the research primitive (output deduped) or as a step in summarization (input deduped).
- **URL ingestion merges with web search:** Both feed the same research output structure. The research primitive has two input channels that produce one unified output.
- **Configurable parameters are enhancement, not dependency:** Every feature works with defaults. Parameters add flexibility without blocking the core flow.

## MVP Definition

### Launch With (v1)

Minimum viable demo — what's needed for the portfolio submission.

- [ ] **SKILL.md orchestrator** — accepts topic + audience, runs the three primitives in sequence, produces final output
- [ ] **Research primitive** — web search for recent developments on the topic, returns structured data with source URLs and dates
- [ ] **Summarize primitive** — transforms research data into TLDR-style items (headline, summary, bullets, TLDR line) with authentic voice
- [ ] **Format primitive** — assembles items into categorized, clean markdown briefing
- [ ] **Deduplication** — research primitive consolidates overlapping stories before passing to summarize
- [ ] **One real example output** — "AI Agents" briefing for software engineers, demonstrating actual value
- [ ] **README** — hiring manager entry point with architecture diagram and usage instructions
- [ ] **DESIGN.md** — architectural rationale documenting composability philosophy

### Add After Validation (v1.x)

Features to add if time permits before submission, or to note as "next steps."

- [ ] **User-provided URL ingestion** — when a user has specific articles to include alongside web search results
- [ ] **Configurable parameters** — item count, time window, category preferences with sensible defaults
- [ ] **Second example output** — different topic (e.g., "developer tools" or "cloud infrastructure") to prove the skill generalizes

### Future Consideration (v2+)

Features to mention in docs but not implement.

- [ ] **Multi-topic orchestration** — generating a full newsletter across multiple topics in one invocation
- [ ] **Integration interfaces** — documented connection points for HubSpot, Slack, Sponsy
- [ ] **Alternative format templates** — different output formats beyond TLDR style (executive briefing, Slack digest, etc.)
- [ ] **Batch processing** — running multiple briefings for different TLDR verticals (AI, DevOps, InfoSec, etc.)

## Feature Prioritization Matrix

| Feature | User Value | Implementation Cost | Priority |
|---------|------------|---------------------|----------|
| Web search research | HIGH | MEDIUM | P1 |
| TLDR-format summarization | HIGH | LOW | P1 |
| Markdown formatting with categories | HIGH | LOW | P1 |
| Composable primitive architecture | HIGH | MEDIUM | P1 |
| Deduplication | MEDIUM | MEDIUM | P1 |
| Real example output | HIGH | LOW | P1 |
| Source attribution (URLs, dates) | MEDIUM | LOW | P1 |
| README + DESIGN.md | HIGH | LOW | P1 |
| User-provided URL ingestion | MEDIUM | MEDIUM | P2 |
| Configurable parameters | MEDIUM | LOW | P2 |
| Progressive disclosure structure | MEDIUM | LOW | P2 |
| Primitive reuse documentation | MEDIUM | LOW | P2 |
| Second example output | LOW | LOW | P3 |

**Priority key:**
- P1: Must have for submission — the demo is incomplete without these
- P2: Should have — adds polish and demonstrates deeper thinking
- P3: Nice to have — include if time permits

## Competitor Feature Analysis

| Feature | Newsletter Curation Tools (Feedly, Quuu, Curated) | AI Writing Tools (Claude, ChatGPT prompts) | This Skill's Approach |
|---------|-----|-----|-----|
| Content discovery | RSS feeds, AI scanning, human curators | User provides context manually | Web search + optional user URLs — automated but topic-focused |
| Summarization | Basic AI summaries, key takeaway extraction | Free-form, depends on prompt quality | Structured TLDR-format output with voice calibration baked in |
| Formatting | Email templates, drag-and-drop editors | User formats manually | Markdown with TLDR's actual category structure |
| Composability | Monolithic tools — can't reuse parts | Prompts are one-shot, not composable | Three independent primitives with clear interfaces |
| Voice consistency | No voice matching — generic summaries | Depends on prompt engineering each time | Voice guidelines embedded in the summarize primitive |
| Integration | API-heavy (Zapier, email platforms) | None built-in | Clean interfaces documented for future integration |

**Key insight:** The differentiator isn't any single feature — it's the *architecture*. Existing tools are either monolithic curation platforms or one-shot prompts. A composable skill with reusable primitives occupies a genuinely different position, which is exactly what the hiring manager is evaluating.

## Sources

- [Readless: Best AI Tools for Newsletter Curation 2026](https://www.readless.app/blog/best-ai-tools-newsletter-curation-2026)
- [Wordable: 10 Best Content Curation Tools 2026](https://wordable.io/content-curation-tools/)
- [MigmaAI: Top 10 AI Tools for Newsletter Creation 2026](https://migma.ai/blog/top-10-ai-tools-for-newsletter-creation-in-2026-mjzfd9vl)
- [Readless: Best Newsletter Management Tools 2026](https://www.readless.app/blog/best-newsletter-management-tools-2026)
- [Claude Code Docs: Extend Claude with Skills](https://code.claude.com/docs/en/skills)
- [Anthropic: Skill Authoring Best Practices](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices)
- [Claude Skills Architecture: Progressive Disclosure](https://claudecn.com/en/blog/claude-skills-architecture/)
- [Paved: TLDR Newsletter and the Art of Content Curation](https://www.paved.com/blog/tldr-newsletter-curation/)
- [Oreate AI: TLDR AI Newsletter Structure](https://www.oreateai.com/blog/tldr-ai-newsletter-structure/b716b466956aa6c014a5625f4546a9d5)
- [The Newsletter Newsletter: Deep Dive into TLDR](https://www.thenewsletternewsletter.xyz/post/tldr-deep-dive)

---
*Feature research for: Claude Code Skill — TLDR Newsletter Briefing Automation*
*Researched: 2026-03-13*
