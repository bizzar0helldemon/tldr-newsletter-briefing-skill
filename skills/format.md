# Format Primitive

Assemble individual TLDR items into a complete, categorized briefing document.

**Voice reference:** [skills/voice.md](voice.md) -- for category definitions and formatting consistency.

## Input Contract

A list of TLDR items matching the summarize primitive's output contract:

| Field | Type | Description |
|-------|------|-------------|
| `headline` | string | Punchy, informative headline |
| `summary` | string | 1-2 sentence "so what" summary |
| `details` | list | 2-4 bullet points with essential facts |
| `tldr` | string | Single-sentence bottom line |
| `category` | string | Category tag from voice.md |
| `source_url` | string | Original source URL |

Plus:

| Parameter | Type | Description |
|-----------|------|-------------|
| `topic` | string | For the briefing header |
| `date` | string | Briefing generation date (YYYY-MM-DD) |

## Output Contract

A single markdown document with the following structure:

1. **Briefing header** -- topic, date, and item count
2. **Items grouped by category** with category headers (H2)
3. **Each item formatted consistently** -- headline as H3, summary paragraph, bullet list, TLDR line, source link
4. **Category order:** Big Tech and Startups, AI and Machine Learning, Programming Frameworks and Libraries, Science and Futuristic Technology, Miscellaneous, Quick Links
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

> Implementation in Phase 4.
