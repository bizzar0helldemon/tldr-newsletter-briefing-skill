---
name: newsletter-briefing
description: >
  Generates a TLDR-style newsletter briefing on a given topic. Use when asked
  to create a newsletter briefing, tech roundup, curated summary, or digest of
  recent developments. Accepts a topic (required) and target audience (optional,
  defaults to "software engineers"). Researches current news via web search,
  summarizes each item in TLDR's signature concise style, and formats into a
  categorized, publication-ready markdown draft.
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
key facts. No editorial voice at this stage.

Full instructions: [skills/research.md](skills/research.md)

## Step 2: Summarize

Transform each research item into a TLDR-style newsletter entry. Each entry gets
a punchy headline, 1-2 sentence summary, 2-4 key detail bullets, and a single-
sentence TLDR line. Assign each item to a category (Big Tech & Startups, AI,
Programming, Science & Futuristic Technology, Miscellaneous). Follow the shared
voice guidelines for tone.

Full instructions: [skills/summarize.md](skills/summarize.md)

## Step 3: Format

Group the summarized items by category. Order sections by editorial priority.
Add section headers, separators, and a briefing header with the topic, date, and
audience. Assemble into a clean, scannable markdown document.

Full instructions: [skills/format.md](skills/format.md)

## Output

Write the final briefing to `output/{topic}-briefing.md` (creating the output
directory if needed). Present a short summary to the user: topic covered, number
of items, categories included, and the output file path.
