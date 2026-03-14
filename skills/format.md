# Format Primitive

Assemble individual TLDR items into a complete, categorized briefing document.

**Voice reference:** [skills/voice.md](voice.md) -- for category definitions and formatting consistency.

## Input Contract

**Consumes:** `TLDRItem[]` from [skills/summarize.md](summarize.md)

A list of TLDR items matching the summarize primitive's output contract:

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `headline` | string | yes | Punchy, informative headline |
| `summary` | string | yes | 1-2 sentence "so what" summary |
| `details` | list | yes for full items | 2-4 bullet points with essential facts |
| `tldr` | string | yes for full items | Single-sentence bottom line |
| `category` | string | yes | Category tag from voice.md |
| `source_url` | string | yes | Original source URL |

Plus:

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `topic` | string | yes | For the briefing header |
| `date` | string | yes | Briefing generation date (YYYY-MM-DD) |

## Output Contract: BriefingDocument

**Produces:** A single markdown document (written to `output/{slug}-briefing.md`)
**Consumed by:** End user (human editor)

A `BriefingDocument` is a single markdown document with the following structural contract:

1. **Briefing header** -- topic, date, and item count
2. **Items grouped by category** with category headers (H2)
3. **Each item formatted consistently** -- headline as H3, summary paragraph, bullet list, TLDR line, source link
4. **Category order:** Big Tech and Startups, AI and Machine Learning, Programming, Frameworks, and Libraries, Science and Futuristic Technology, Miscellaneous, Quick Links
5. **Only include categories that have items** -- skip empty categories

### Output Template

```markdown
# TLDR Briefing: [Topic]

**Date:** [YYYY-MM-DD] | **Items:** [count]

---

## Big Tech and Startups

### [Headline]

[1-2 sentence summary.]

- [Detail bullet]
- [Detail bullet]

**TLDR:** [Single-sentence takeaway.]

[Source]([URL])

---

## AI and Machine Learning

### [Headline]

[1-2 sentence summary.]

- [Detail bullet]
- [Detail bullet]
- [Detail bullet]

**TLDR:** [Single-sentence takeaway.]

[Source]([URL])

---
```

## Instructions

### Step 1: Collect Category Groups

Organize the input items by their `category` field into groups. Use this fixed priority order:

1. Big Tech and Startups
2. AI and Machine Learning
3. Programming, Frameworks, and Libraries
4. Science and Futuristic Technology
5. Miscellaneous
6. Quick Links

Only include categories that have at least one item. Skip empty categories entirely.

### Step 2: Render the Briefing Header

Output the document header using the topic and date parameters:

```
# TLDR Briefing: {topic}

**Date:** {date} | **Items:** {count}
```

The item count includes ALL items across every category -- both full entries and Quick Links entries.

Follow the header with a horizontal rule (`---`).

### Step 3: Render Each Category Section

For each non-empty category in priority order, render an H2 header with the category name, then render each item using the appropriate format.

**Full item format** (all categories except Quick Links):

```
### {headline}

{summary}

- {detail bullet 1}
- {detail bullet 2}

**TLDR:** {tldr}

[Source]({source_url})
```

Render each field as-is from the input. Do not rewrite headlines, summaries, detail bullets, or TLDR lines. This is an assembly step, not an editing step.

**Quick Links format:**

```
- **{headline}** -- {summary} ([source]({source_url}))
```

Quick Links items render as single-line bullet entries. Do not force them into the full item template.

**Metadata stripping:** The summarize primitive outputs items with a `*Category: X | Source: [link](URL)*` metadata line. Do NOT include this metadata line in the formatted output. The category is already represented by the H2 section header, and the source URL is rendered separately as `[Source]({URL})` for full items or inline `([source]({URL}))` for Quick Links.

### Step 4: Place Separators

Place a horizontal rule (`---`) between each category section. Do NOT place horizontal rules between items within the same category. Items within a category flow together without separators.

Pattern: `header --- category1 --- category2 --- category3`

No trailing rule after the last category.
