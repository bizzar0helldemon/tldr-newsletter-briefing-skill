---
phase: 02-research-primitive
plan: 02
subsystem: research
tags: [url-ingestion, webfetch, research, fallback-handling]
dependency_graph:
  requires: [02-01 web search research instructions]
  provides: [complete URL ingestion with fallback, cross-pool deduplication, unified research primitive]
  affects: [SKILL.md Step 1, summarize primitive input]
tech_stack:
  added: []
  patterns: [graceful degradation on WebFetch failure, structured extraction prompt, cross-pool deduplication]
key_files:
  modified: [skills/research.md]
decisions:
  - "Expanded WebFetch prompt with explicit return format for consistent parsing"
  - "Fallback logs warning and continues rather than stopping pipeline"
  - "Cross-pool dedup prefers user-provided URL versions over search results"
metrics:
  duration: "1 min"
  completed: "2026-03-13"
---

# Phase 2 Plan 2: URL Ingestion and Unified Pipeline Summary

Refined URL ingestion step with structured extraction prompt, graceful WebFetch fallback, cross-pool dedup preference, and pipeline flow annotations connecting both input paths.

## What Was Done

### Task 1: Refine URL ingestion and update research flow

The URL ingestion step (Step 2) was already added by 02-01 as a Rule 2 deviation. This plan refined it with the following additions:

1. **Structured extraction prompt** -- Expanded the WebFetch prompt from a single-line instruction to a detailed format with explicit return structure (Title/Date/Summary/Key facts), improving consistency of parsed responses.

2. **Graceful fallback handling** -- Added explicit fallback behavior: if WebFetch fails for a URL, log a warning note and continue processing remaining URLs instead of stopping.

3. **Cross-pool deduplication note** -- Added guidance to Step 5 that dedup applies across both URL-ingested and search-discovered items, with preference for user-provided URLs when stories overlap.

4. **Population step skip note** -- Added clarification to Step 4 that URL-ingested items already have populated fields from WebFetch and skip snippet-based population.

5. **Two input paths intro** -- Added introductory note at the top of Instructions explaining the dual-path architecture (web search always runs, URL ingestion runs conditionally).

## Deviations from Plan

None -- the plan was adapted to build on 02-01's existing URL ingestion step rather than creating it from scratch. All refinements specified in the plan were applied to the existing content.

## Commits

| Task | Commit | Description |
|------|--------|-------------|
| 1 | 34e8197 | Refine URL ingestion with structured prompt, fallback, and cross-pool dedup |

## Verification

- [x] URL ingestion step exists with WebFetch instructions and structured extraction prompt
- [x] Steps correctly numbered 1-6
- [x] Fallback handling for WebFetch failures present
- [x] Deduplication step references both URL-ingested and search-discovered items
- [x] Item population step notes URL-ingested items skip this step
- [x] Introductory note about two input paths present
- [x] Input Contract and Output Contract unchanged
- [x] No placeholder text or TODOs remain

## Phase 2 Completion

This was the final plan in Phase 2. The research primitive is now complete:

- **RSRC-01** (web search research logic): Addressed by 02-01
- **RSRC-02** (URL ingestion): Addressed by 02-01 (initial) + 02-02 (refinements)
- **RSRC-03** (unified output format): Both input paths produce identical structured items per the Output Contract

The research primitive at `skills/research.md` is a complete, self-contained instruction set that a Claude instance can follow to research any topic with or without user-provided URLs.
