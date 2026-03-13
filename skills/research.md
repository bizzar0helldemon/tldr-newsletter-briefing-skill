# Research Primitive

Research recent developments on a topic using web search and optional URL ingestion.

## Input Contract

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `topic` | string | yes | The subject to research (e.g., "AI agents", "Rust ecosystem") |
| `audience` | string | no (default: "software engineers") | Who the briefing targets -- influences search terms and relevance filtering |
| `urls` | list | no | Specific article URLs to fetch and ingest directly alongside search results |

## Output Contract

Produce a list of **5-8 research items** in structured markdown. Each item contains:

| Field | Type | Description |
|-------|------|-------------|
| `title` | string | Descriptive title of the development |
| `source_url` | string | Original source URL |
| `date` | string | Publication or event date (YYYY-MM-DD when available) |
| `summary` | string | 2-3 sentence factual summary -- lightly narrated, no editorial voice |
| `key_facts` | list | 3-5 specific facts (numbers, names, dates, technical details) |

### Output Template

```markdown
### [Item Title]

- **Source:** [URL]
- **Date:** [YYYY-MM-DD]

[2-3 sentence factual summary of the development.]

**Key facts:**
- [Specific fact with numbers, names, or dates]
- [Another concrete detail]
- [Technical detail or measurement]
```

## Instructions

> Implementation in Phase 2.

**Approach notes:**

1. **Web search strategy** -- construct targeted queries combining topic, audience context, and recency signals. Run multiple queries to cover different angles.
2. **URL ingestion** -- if user provides URLs, fetch and extract article content directly. This lives within the research primitive rather than as a separate file, since ingestion and search are tightly coupled steps in the same data-gathering concern.
3. **Deduplication** -- detect and merge items covering the same underlying story from different sources. Prefer primary sources over aggregator coverage.
4. **Relevance filtering** -- score items by relevance to the stated topic and audience. Drop items that are tangential or outdated. Target 5-8 high-signal items.
