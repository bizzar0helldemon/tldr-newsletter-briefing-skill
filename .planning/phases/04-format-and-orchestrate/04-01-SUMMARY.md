---
phase: 04-format-and-orchestrate
plan: 01
subsystem: format-primitive
tags: [formatting, document-assembly, categories]
dependency_graph:
  requires: [summarize-primitive]
  provides: [format-instructions, document-assembly-logic]
  affects: [SKILL.md-orchestration]
tech_stack:
  added: []
  patterns: [dual-format-rendering, category-priority-ordering]
key_files:
  modified:
    - skills/format.md
decisions:
  - Metadata stripping explicitly called out to prevent category/source duplication in output
metrics:
  duration: 1 min
  completed: 2026-03-13
---

# Phase 4 Plan 1: Format Primitive Instructions Summary

Document assembly instructions for the format primitive -- category grouping with fixed priority order, dual-format rendering (full items vs Quick Links bullets), metadata stripping from summarize output, and separator placement between categories only.

## What Was Done

### Task 1: Write format.md Instructions section

Replaced the Phase 4 placeholder with a complete 4-step instruction sequence:

1. **Step 1 - Collect Category Groups:** Items organized by category field using fixed priority order (Big Tech and Startups through Quick Links). Empty categories skipped entirely.

2. **Step 2 - Render the Briefing Header:** Topic, date, and total item count rendered as document header followed by horizontal rule.

3. **Step 3 - Render Each Category Section:** Dual-format rendering -- full items get H3 headline, summary paragraph, bullet list, TLDR line, and source link; Quick Links get single-line bullet entries. Explicit instruction to strip the `*Category: X | Source: [link](URL)*` metadata line from summarize output.

4. **Step 4 - Place Separators:** Horizontal rules between category sections only, never between items within a category. No trailing rule.

## Deviations from Plan

None -- plan executed exactly as written.

## Commits

| Task | Commit | Message |
|------|--------|---------|
| 1 | 92c47be | feat(04-01): add document assembly instructions to format primitive |

## Self-Check: PASSED

- skills/format.md: FOUND
- Commit 92c47be: FOUND
