# Summarize Primitive

Transform research items into TLDR-voiced newsletter entries.

**Voice reference:** [skills/voice.md](voice.md)

## Input Contract

A list of research items matching the research primitive's output contract:

| Field | Type | Description |
|-------|------|-------------|
| `title` | string | Descriptive title of the development |
| `source_url` | string | Original source URL |
| `date` | string | Publication or event date |
| `summary` | string | 2-3 sentence factual summary |
| `key_facts` | list | 3-5 specific facts |

Plus:

| Parameter | Type | Description |
|-----------|------|-------------|
| `audience` | string | Carried forward from research -- calibrates tone and technical depth |

## Output Contract

Produce a list of **TLDR items**, one per research item. Each contains:

| Field | Type | Description |
|-------|------|-------------|
| `headline` | string | Punchy, informative headline per voice.md guidelines |
| `summary` | string | 1-2 sentence "so what" for a busy tech professional |
| `details` | list | 2-4 bullet points with essential facts |
| `tldr` | string | Single-sentence bottom line |
| `category` | string | One of the categories defined in voice.md |
| `source_url` | string | Passed through from the research item |

### Output Template

```markdown
### [Headline]

[1-2 sentence summary answering "so what?"]

- [Essential fact or detail]
- [Another key point with specific numbers]
- [Technical detail relevant to audience]

**TLDR:** [Single-sentence takeaway.]

*Category: [category name] | Source: [URL]*
```

## Instructions

> Implementation in Phase 3.
