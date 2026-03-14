---
phase: 06-contracts-and-invariants
plan: 01
subsystem: primitives
tags: [contracts, types, traceability, data-flow]
dependency_graph:
  requires: []
  provides: [ResearchItem-type, TLDRItem-type, BriefingDocument-type, producer-consumer-chain]
  affects: [skills/research.md, skills/summarize.md, skills/format.md]
tech_stack:
  added: []
  patterns: [named-type-contracts, producer-consumer-declarations, required-optional-markers]
key_files:
  modified:
    - skills/research.md
    - skills/summarize.md
    - skills/format.md
decisions: []
metrics:
  duration: 1 min
  completed: 2026-03-14
---

# Phase 6 Plan 1: Formalize Data Contracts Summary

Named type contracts (ResearchItem, TLDRItem, BriefingDocument) with required/optional markers and producer/consumer declarations across all three primitives, creating a fully traceable data pipeline.

## What Was Done

### Task 1: research.md and summarize.md contracts (622accb)

- research.md Output Contract renamed to `ResearchItem` with `Produces`/`Consumed by` header
- Added Required column to research.md output field table (title=yes, source_url=yes, date=no, summary=yes, key_facts=yes min 2)
- summarize.md Input Contract gets `Consumes: ResearchItem[] from research.md` header with Required column
- summarize.md Output Contract renamed to `TLDRItem` with `Produces`/`Consumed by` header
- Added Required column to summarize.md output field table with Quick Links conditional markers inline (details and tldr marked "absent for Quick Links items")
- No separate QuickLinkItem type created -- conditional fields handled within TLDRItem

### Task 2: format.md contracts (41662ed)

- format.md Input Contract gets `Consumes: TLDRItem[] from summarize.md` header with Required column
- format.md Output Contract renamed to `BriefingDocument` with `Produces`/`Consumed by: End user (human editor)` header
- Output contract reframed as structural contract under named type
- All instruction steps (1-4) preserved unchanged

## Traceability Chain

```
research.md ──produces──> ResearchItem[] ──consumed by──> summarize.md
summarize.md ──produces──> TLDRItem[] ──consumed by──> format.md
format.md ──produces──> BriefingDocument ──consumed by──> End user (human editor)
```

Every field (e.g., `source_url`) can be traced from ResearchItem through TLDRItem to BriefingDocument using contract sections alone.

## Deviations from Plan

None -- plan executed exactly as written.

## Commits

| Task | Commit | Description |
|------|--------|-------------|
| 1 | 622accb | feat(06-01): add named types and required/optional markers to research.md and summarize.md |
| 2 | 41662ed | feat(06-01): add named types and required/optional markers to format.md |
