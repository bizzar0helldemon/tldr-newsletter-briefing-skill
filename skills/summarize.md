# Summarize Primitive

Transform research items into TLDR-voiced newsletter entries.

**Voice reference:** [skills/voice.md](voice.md)

## Input Contract

**Consumes:** `ResearchItem[]` from [skills/research.md](research.md)

A list of research items matching the research primitive's output contract:

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `title` | string | yes | Descriptive title of the development |
| `source_url` | string | yes | Original source URL |
| `date` | string | no | Publication or event date |
| `summary` | string | yes | 2-3 sentence factual summary |
| `key_facts` | list | yes (min 2) | 3-5 specific facts |

Plus:

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `audience` | string | yes | Carried forward from research -- calibrates tone and technical depth |

## Output Contract: TLDRItem

**Produces:** `TLDRItem[]` (one per research item)
**Consumed by:** [skills/format.md](format.md)

Produce a list of **TLDR items**, one per research item. Each contains:

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `headline` | string | yes | Punchy, informative headline per voice.md guidelines |
| `summary` | string | yes | 1-2 sentence "so what" for a busy tech professional |
| `details` | list | yes for full items (min 2, max 4); absent for Quick Links items | 2-4 bullet points with essential facts |
| `tldr` | string | yes for full items; absent for Quick Links items | Single-sentence bottom line |
| `category` | string | yes | One of the categories defined in voice.md |
| `source_url` | string | yes | Passed through from the research item |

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

### Step 1: Load Voice Reference

Read [skills/voice.md](voice.md) before processing any items. Internalize the voice rules, headline patterns, and anti-patterns.

**Apply these guidelines to EVERY item -- no drift allowed.**

### Step 2: Process Each Research Item

For each research item from the input, perform Steps 3-7 in sequence.

**Voice-check reminder:** Before writing each item, re-read the voice rules. Watch for:
- Hedging language ("reportedly", "according to sources")
- Hype words ("revolutionary", "game-changing", "groundbreaking")
- Bullets longer than one sentence
- TLDR lines that repeat the headline

### Step 3: Write the Headline

- 6-12 words typical, but shorter is fine when the name or number tells the story.
- Lead with the actor or technology, not filler phrases.
- No clickbait, no question headlines.
- If the research item title is already punchy and informative, it can be used with minimal editing. Don't rewrite for the sake of rewriting.

### Step 4: Write the Summary

- Exactly 1-2 sentences (almost always 2).
- First sentence: what happened. Second sentence: why it matters.
- Front-load significance. State impact, not just the event.
- **Audience calibration:** For technical audiences, include specific technical details (API names, model sizes, benchmark numbers). For non-technical audiences, frame in business impact terms.

### Step 5: Write Detail Bullets

- 2-4 bullets, each one concrete fact.
- Use specific numbers, dates, names, versions from the research item's `key_facts`.
- Each bullet is ONE sentence maximum. No "Additionally" or "Furthermore" starters.
- If the research item has fewer than 2 usable `key_facts`, this item is a Quick Links candidate (see Step 7a).

### Step 6: Write the TLDR Line

- Single sentence takeaway.
- The TLDR line frames impact or what to watch for -- it is NOT a restatement of the headline. If the headline says WHAT happened, the TLDR line says WHY it matters or WHAT comes next.
- Pattern: "[Actor] is [doing X] to [achieve Y] -- [concrete detail or timeline]."

### Step 7: Assign Category

Use this decision tree. **First match wins:**

1. Major company (FAANG, well-funded startup >$100M) making a business move (funding, acquisition, product launch, leadership change)? --> **Big Tech and Startups**
2. Primarily about AI/ML models, training, inference, AI products, or AI policy? --> **AI and Machine Learning**
3. About developer tools, programming languages, frameworks, libraries, or OSS releases? --> **Programming, Frameworks, and Libraries**
4. About scientific research, hardware, space, biotech, or emerging technology? --> **Science and Futuristic Technology**
5. Does not fit above categories? --> **Miscellaneous**
6. Too thin for a full item (fewer than 2 key facts, very minor development)? --> **Quick Links**

When an item fits multiple categories, the FIRST matching rule wins. Example: Meta's AI chips = "Big Tech and Startups" (company business move), not "AI and Machine Learning" (even though chips are AI-related).

### Step 7a: Quick Links Handling

If an item has fewer than 2 extractable `key_facts` OR covers a minor development, convert to Quick Links format instead of the full template:

```
- **[Headline]** -- [Single sentence summary.] ([source](URL))
```

Quick Links items skip the detail bullets and TLDR line.

---

### Few-Shot Examples

**Example 1 -- Big Tech item:**

Input (research item):
- Title: Meta announces four new custom AI chips for data centers
- source_url: https://example.com/meta-chips
- Date: 2026-03-11
- Summary: Meta revealed four new custom silicon chips (MTIA 300-500 series) designed to reduce dependency on external GPU suppliers and lower inference costs. The chips target different workloads from content ranking to large model training.
- key_facts: MTIA 300 enters production immediately for content ranking; MTIA 450 and 500 target 2027 deployment; Goal is to diversify away from NVIDIA dependency; Custom chips reduce per-query inference costs

Output (TLDR item):

```markdown
### Meta Unveils Four Custom AI Chips to Cut NVIDIA Dependency

Meta announced its MTIA 300-500 chip series, homegrown silicon designed to diversify hardware sources and slash inference costs across its AI workloads.

- MTIA 300 enters production now for content ranking and recommendation
- MTIA 450 and 500 variants target 2027 for large model training
- Move reduces reliance on NVIDIA GPUs for data center compute
- Custom silicon lowers per-query inference costs at Meta's scale

**TLDR:** Meta is building its own chip stack to control AI infrastructure costs -- the MTIA 300 ships now, with beefier variants arriving in 2027.

*Category: Big Tech and Startups | Source: [link](https://example.com/meta-chips)*
```

**Example 2 -- Programming item:**

Input (research item):
- Title: Temporal API officially ships in all major browsers
- source_url: https://example.com/temporal-ships
- Date: 2026-03-10
- Summary: The Temporal API, a modern replacement for JavaScript's Date object, has reached baseline availability across Chrome, Firefox, Safari, and Edge. It provides 200+ utility methods for timezone-aware date/time handling without external libraries.
- key_facts: Replaces the Date object after 9 years of standards work; Over 200 utility methods for date/time operations; Eliminates need for libraries like moment.js and date-fns; All major browsers now support it natively

Output (TLDR item):

```markdown
### JavaScript's Temporal API Reaches All Major Browsers

The Temporal API -- JavaScript's long-awaited Date replacement -- has hit baseline availability in Chrome, Firefox, Safari, and Edge after 9 years of standards work.

- Over 200 utility methods for timezone-aware date/time handling
- Designed to replace moment.js, date-fns, and similar libraries
- Native support eliminates the most common date-related footgun in web development

**TLDR:** If you're still importing a date library, Temporal makes it native -- 9 years of standards work just landed in every major browser.

*Category: Programming, Frameworks, and Libraries | Source: [link](https://example.com/temporal-ships)*
```

---

### Step 8: Assemble Output

- Format each item using the Output Template from the Output Contract section above.
- Quick Links items use the single-line format from Step 7a.
- Separate full items with a blank line between each.
- Group Quick Links together at the end under a `### Quick Links` header (if any exist).
