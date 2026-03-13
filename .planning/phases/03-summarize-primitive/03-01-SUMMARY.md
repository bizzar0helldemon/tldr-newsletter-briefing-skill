# Phase 3 Plan 1: Summarization Workflow Summary

Complete transformation instructions with few-shot examples, category decision tree, and Quick Links handling for the summarize primitive.

**One-liner:** 8-step transformation workflow converting research items into TLDR-voiced newsletter entries with category assignment and thin-item handling.

## What Was Done

### Task 1: Write transformation workflow with few-shot examples

Replaced the "Implementation in Phase 3" placeholder in `skills/summarize.md` with a complete Instructions section containing 8 steps (plus Step 7a for Quick Links):

1. **Step 1: Load Voice Reference** -- Read voice.md before processing, with drift prevention reminder
2. **Step 2: Process Each Research Item** -- Loop with voice-check reminder (hedging, hype, bullet length, TLDR repetition)
3. **Step 3: Write the Headline** -- 6-12 words, actor-first, no clickbait, don't rewrite good titles
4. **Step 4: Write the Summary** -- 1-2 sentences (what happened + why it matters), audience calibration for technical vs. non-technical
5. **Step 5: Write Detail Bullets** -- 2-4 concrete facts from key_facts, one sentence max, Quick Links detection
6. **Step 6: Write the TLDR Line** -- Impact/what-to-watch framing, explicitly NOT a headline restatement
7. **Step 7: Assign Category** -- 6-entry decision tree with first-match-wins priority ordering
8. **Step 7a: Quick Links Handling** -- Single-line format for thin items (fewer than 2 key facts)
9. **Step 8: Assemble Output** -- Template formatting, Quick Links grouped at end

Two few-shot examples included:
- **Example 1 (Big Tech):** Meta custom AI chips -- demonstrates category assignment for company-move items
- **Example 2 (Programming):** Temporal API browser support -- demonstrates developer-tools category

**Commit:** `18c0c6b` -- `feat(03-01): add transformation workflow instructions to summarize primitive`

## Key Files

| File | Action | Description |
|------|--------|-------------|
| `skills/summarize.md` | Modified | Added complete Instructions section (129 lines added, 184 total) |

## Deviations from Plan

None -- plan executed exactly as written.

## Verification Results

- [x] "Implementation in Phase 3" placeholder removed
- [x] Steps 1-8 (including 7a) present
- [x] Exactly 2 few-shot examples (Meta chips + Temporal API)
- [x] Category decision tree has 6 entries with priority ordering
- [x] Quick Links handling in Step 7a
- [x] Voice drift reminders in Steps 1 and 2
- [x] Audience calibration in Step 4
- [x] TLDR line instruction says "NOT a restatement of the headline"
- [x] File under 500 lines (184 lines)
- [x] Input Contract and Output Contract unchanged

## Duration

~1 min
