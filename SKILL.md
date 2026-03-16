---
name: newsletter-briefing
description: >
  Generates a TLDR-style newsletter briefing on a given topic. Use when asked
  to create a newsletter briefing, tech roundup, news digest, curated summary,
  or report on recent developments in any tech area. Accepts a topic (required)
  and target audience (optional, defaults to "software engineers"). Researches
  current news via web search, summarizes each item in TLDR's concise style,
  and formats a categorized, publication-ready draft.
allowed-tools: WebSearch, WebFetch, Read, Write
---

# Newsletter Briefing Pipeline

Parse the user's request to extract:

- **Topic** (required): the subject to research (e.g., "AI agents", "Rust ecosystem")
- **Audience** (optional, default: "software engineers"): who the briefing targets
- **URLs** (optional): any links the user provides for direct article ingestion

If the topic is missing, ask for it before proceeding.

## Step 1: Research

Search the web for 5-8 recent, noteworthy developments on the topic. If the user
provided URLs, fetch and ingest those articles alongside search results. Produce
structured research items with titles, source URLs, dates, factual summaries, and
key facts. No editorial voice at this stage. This step produces a list of
structured research items. Carry the full list forward to Step 2, along with
the audience parameter.

Full instructions: [skills/research.md](skills/research.md)

## Step 2: Summarize

Transform each research item into a TLDR-style newsletter entry. Each entry gets
a punchy headline, 1-2 sentence summary, 2-4 key detail bullets, and a single-
sentence TLDR line. Assign each item to a category (Big Tech & Startups, AI,
Programming, Science & Futuristic Technology, Miscellaneous). Follow the shared
voice guidelines for tone. Pass all research items from Step 1 and the audience
parameter to the summarize primitive. This step produces a list of TLDR-formatted
items with category assignments. Carry the full list forward to Step 3.

Full instructions: [skills/summarize.md](skills/summarize.md)

## Step 3: Format

Group the summarized items by category. Order sections by editorial priority.
Add section headers, separators, and a briefing header with the topic, date, and
audience. Assemble into a clean, scannable markdown document. Pass all summarized items
from Step 2, the topic, and today's date to the format primitive. This step
produces the final markdown document.

Full instructions: [skills/format.md](skills/format.md)

## Output

Generate the filename by lowercasing the topic and replacing spaces with hyphens.
Example: "AI Agents" becomes `ai-agents-briefing.md`.

### Claude.ai / Desktop

Present the final briefing as a markdown Artifact titled "TLDR Briefing: {topic}".
The Artifact should contain the complete briefing document. In the chat message,
display only the summary below -- do NOT repeat the full briefing in chat.

### Claude Code / CLI

Write the final briefing to `output/{slug}-briefing.md`.

### Fallback

If neither Artifacts nor file writing is available, display the full briefing
directly in the chat message.

### Summary

After delivering the briefing via any path above, present this summary in chat:

```
**Briefing Complete**
- **Topic:** {topic}
- **Audience:** {audience}
- **Items:** {count} ({N} full entries, {M} quick links)
- **Categories:** {list of categories that have items}
- **Output:** Artifact (Desktop) or `output/{slug}-briefing.md` (CLI)
```
