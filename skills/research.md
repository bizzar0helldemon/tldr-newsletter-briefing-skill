# Research Primitive

Research recent developments on a topic using web search and optional URL ingestion.

## Input Contract

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `topic` | string | yes | The subject to research (e.g., "AI agents", "Rust ecosystem") |
| `audience` | string | no (default: "software engineers") | Who the briefing targets -- influences search terms and relevance filtering |
| `urls` | list | no | Specific article URLs to fetch and ingest directly alongside search results |

## Output Contract: ResearchItem

**Produces:** `ResearchItem[]` (list of 5-8 items)
**Consumed by:** [skills/summarize.md](summarize.md)

Produce a list of **5-8 research items** in structured markdown. Each item contains:

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `title` | string | yes | Descriptive title of the development |
| `source_url` | string | yes | Original source URL |
| `date` | string | no (default: "unknown") | Publication or event date (YYYY-MM-DD when available) |
| `summary` | string | yes | 2-3 sentence factual summary -- lightly narrated, no editorial voice |
| `key_facts` | list | yes (min 2) | 3-5 specific facts (numbers, names, dates, technical details) |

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

This primitive handles two input paths: **web search** (always runs) and **URL ingestion** (runs only if the user provided URLs). Both paths produce items in the same structured format, which are merged before deduplication.

Follow these steps in order. Derive `current_month` and `current_year` from today's date at runtime.

### Step 1: Construct Search Queries

Build 5 targeted search queries from the provided `topic` and `audience` parameters:

1. **Broad recent coverage:** `"{topic} latest news {current_month} {current_year}"`
2. **Audience-targeted angle:** `"{topic} for {audience} {current_year}"`
3. **Event and launch focused:** `"{topic} announced released launched {current_year}"`
4. **Primary-source angle:** `"{topic} official blog announcement press release {current_year}"`
5. **Analysis and implications:** `"{topic} analysis implications {audience} {current_year}"`

Run each query using the WebSearch tool. Do NOT use `allowed_domains` or `blocked_domains` unless the user specified domain restrictions in the input.

### Step 2: Ingest User-Provided URLs

If the user supplied a `urls` list in the input, process each URL in this step. If no URLs were provided, skip to Step 3.

For each user-provided URL, call WebFetch with the URL and the following prompt:

> Extract from this article:
> 1. Article title
> 2. Publication date (YYYY-MM-DD format, or "unknown" if not found)
> 3. A 2-3 sentence factual summary -- what happened and why it matters
> 4. 3-5 key facts: specific numbers, names, dates, versions, or measurements
>
> Return in this exact format:
> Title: ...
> Date: ...
> Summary: ...
> Key facts:
> - ...
> - ...
> - ...

Parse the WebFetch response into a candidate item matching the same structure as search-discovered candidates: title, source_url (the user-provided URL), date, summary, and key_facts.

**Fallback handling:** If WebFetch fails for a URL (returns an error or empty content), do NOT stop the research process. Instead, log a note: "**Note:** Could not fetch [URL] -- the site may require authentication or block automated access. Skipping this URL." Continue with the remaining URLs.

Add all successfully ingested URL items to the candidate pool alongside search-discovered candidates. User-provided URLs bypass the triage filters in Step 3 -- they are always included in the candidate pool since the user explicitly selected them.

### Step 3: Triage Search Results

From all search results across the 5 queries, collect candidate items. For each candidate, extract:

- **Title** from the search result title
- **Source URL** from the search result link
- **Preliminary summary** from the search snippet

Discard candidates that match any of the following:

- Wikipedia or encyclopedia entries
- Vendor marketing pages without news content (product landing pages, pricing pages, feature lists)
- Results older than 60 days based on date signals in the snippet
- Duplicates of an already-collected candidate (same URL or clearly the same underlying story)

Do NOT WebFetch search result URLs at this stage. Search snippets contain enough information for triage. WebFetch is reserved for user-provided URLs (handled in Step 2) and for enrichment of thin candidates (handled in Step 4).

### Step 4: Populate Structured Items

URL-ingested items (from Step 2) already have fully populated fields from WebFetch extraction. This step applies only to search-discovered candidates that need field population from snippets.

For each triaged candidate (target 10-15 candidates at this stage), populate the Output Template fields:

- **title:** Rewrite the search result title into a clear, descriptive headline. Be informative, not clickbait. Example: "OpenAI Releases GPT-5 with Native Tool Use" rather than "This Changes Everything."
- **source_url:** The original URL from the search result.
- **date:** Extract from the search snippet if available in any recognizable date format. Convert to YYYY-MM-DD. If no date is discernible, mark as "unknown."
- **summary:** Write a 2-3 sentence factual summary based on the search snippet. No editorial voice -- state what happened and why it matters factually.
- **key_facts:** Extract 3-5 specific facts from the snippet -- numbers, names, dates, versions, measurements, funding amounts, user counts.

If a candidate has fewer than 3 key facts extractable from the snippet, use WebFetch to fetch the source URL with this prompt:

> "Extract from this article: 1) Publication date (YYYY-MM-DD), 2) A 2-3 sentence factual summary, 3) 3-5 key facts with specific numbers, names, dates, or versions."

Use the fetched data to fill in missing fields. If WebFetch fails or returns insufficient data, keep the candidate only if it has at least 2 key facts and a complete summary.

### Step 5: Deduplicate and Filter

URL-ingested items and search-discovered items are in the same candidate pool. Apply deduplication across both -- a user-provided URL may cover the same story as a search result. Prefer the user-provided URL version when stories overlap, since the user explicitly requested it.

#### 5a: Group by Same Announcement

Group items that cover the same underlying event or announcement. Two items are the same story if ANY of these are true:

- They reference the same product launch, funding round, acquisition, or research paper
- They quote or link to the same primary source (blog post, press release, official statement)
- Removing outlet-specific framing, the core facts (who, what, when) are identical

Items that share a company or topic but cover different announcements are NOT duplicates. Example: "Meta releases new chip" and "Meta Q4 earnings" are separate stories.

#### 5b: Pick the Best Item per Group

For each group of duplicates, select the single best item using these criteria in priority order:

1. **User-provided URL wins.** If the user explicitly provided a URL that covers this story, keep that version regardless of other signals.
2. **Source authority.** Prefer items in this order:
   - Official source (the organization's own blog, GitHub release page, press release)
   - Primary reporting (outlet that broke the story or has original interviews)
   - Aggregator coverage (outlets summarizing other outlets' reporting)
3. **Completeness.** Among items at the same authority level, prefer the item with:
   - More populated key_facts (count of specific, concrete facts)
   - A known publication date (over "unknown")
   - A complete summary (2-3 sentences over 1 sentence)
4. **Recency.** If still tied, prefer the most recently published version.

#### 5c: Score for Audience Relevance

After deduplication, score remaining items for audience relevance. For each item, ask: would a `{audience}` professional find this directly relevant to their work or interests? Items that are tangential to the audience's daily concerns should be dropped.

Select the top 5-8 items by relevance. If fewer than 5 items remain after filtering, relax the relevance threshold slightly and include the next-best candidates.

### Step 6: Format Output

Format each selected item using the Output Template defined in the Output Contract section above. Separate items with a blank line between each one. Do not add any wrapper, header, or footer -- output only the list of structured items.

The output of the research primitive is this list of structured items. It will be consumed by the summarize primitive next.
