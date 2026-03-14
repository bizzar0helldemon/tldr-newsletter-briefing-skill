# Architecture Research: v1.1 Integration

**Domain:** Composable Claude Code Skills / Newsletter Briefing Automation
**Researched:** 2026-03-13
**Focus:** How v1.1 features integrate with the existing skill architecture
**Confidence:** HIGH

## Executive Assessment

**Most v1.1 requirements are already implemented.** A detailed reading of the existing primitives reveals that the v1 build shipped deduplication (RSRC-04), multi-query search (RSRC-05), and structured data contracts (ARCH-04) as part of the core implementation. The actual new work in v1.1 is primarily documentation -- a DESIGN.md file and enhanced cross-domain reuse narrative -- plus minor contract formalization.

This is good news for the roadmap: v1.1 is a documentation and polish milestone, not a functional rework.

## Existing vs New Work Analysis

### Already Implemented (No Code Changes Needed)

| Requirement | Where It Exists | Evidence |
|-------------|-----------------|----------|
| **RSRC-04** (Dedup) | `skills/research.md` Step 5, lines 119-133 | Story-level grouping, primary-source preference, completeness ranking, recency tiebreaker. Fully specified. |
| **RSRC-05** (Multi-query) | `skills/research.md` Step 1, lines 47-55 | Three distinct queries: broad coverage, audience-targeted, event-focused. Each uses different search angles. |
| **ARCH-04** (Data contracts) | All three primitives | research.md lines 6-39 (Input + Output Contract sections), summarize.md lines 8-52, format.md lines 8-34. Each has markdown tables with field names, types, and descriptions. |

### Partially Implemented (Enhancement Needed)

| Requirement | What Exists | What's Missing |
|-------------|-------------|----------------|
| **ARCH-04** (contracts, enhanced) | Per-primitive contract sections | No centralized contract reference. No explicit cross-reference between research output and summarize input. The contracts are correct but readers must open each file to trace data flow. |
| **ARCH-05** (Cross-domain reuse) | README.md lines 37-41 table has "Reuse Potential" column; lines 65-76 "Beyond Newsletters" section mentions 3 reuse scenarios | Descriptions are brief one-liners. No worked examples showing how a primitive would actually be invoked in a non-newsletter context. |

### Not Yet Implemented (New Work)

| Requirement | Deliverable | Scope |
|-------------|-------------|-------|
| **DOCS-03** (DESIGN.md) | New file at project root | Architectural rationale document: why composable primitives, why this data flow, why markdown-only, design tradeoffs |
| **DOCS-04** (TLDR hiring connection) | Section within DESIGN.md | Explicit mapping: design choice -> TLDR hiring need it demonstrates |

## Integration Points for New Work

### 1. DESIGN.md (New File)

**Location:** Project root (`DESIGN.md`)
**Purpose:** Explain WHY the architecture looks the way it does, not WHAT it does (README covers the what).
**Reads from:** All existing files for reference -- does not modify any of them.
**No existing files change.** This is purely additive.

**Recommended sections:**

```
DESIGN.md
  - Why Composable Primitives (not monolithic)
  - Why Reference Files (not subagent spawning)
  - Why Structured Contracts (not prose handoffs)
  - Why Sequential Pipeline (not parallel)
  - Data Contract Architecture (centralized view of all 3 boundaries)
  - Cross-Domain Reuse Patterns (worked examples)
  - Connection to TLDR's Needs (design -> hiring requirement mapping)
  - Scaling Path (how this evolves in production)
```

**Key architectural insight:** DESIGN.md should NOT duplicate contract tables from the primitives. It should reference them (`see skills/research.md, Output Contract`) and provide the cross-boundary view -- showing how research output maps field-by-field to summarize input, and summarize output maps to format input.

### 2. Contract Formalization (Enhancement to DESIGN.md)

**No changes to existing primitives.** The contracts are already well-defined in each file. What DESIGN.md adds is the cross-boundary traceability view:

```
Research Output          Summarize Input           Match?
─────────────────────    ─────────────────────     ──────
title (string)      -->  title (string)            Exact
source_url (string) -->  source_url (string)       Exact
date (string)       -->  date (string)             Exact (consumed but not output)
summary (string)    -->  summary (string)          Exact
key_facts (list)    -->  key_facts (list)           Exact

Summarize Output         Format Input              Match?
─────────────────────    ─────────────────────     ──────
headline (string)   -->  headline (string)         Exact
summary (string)    -->  summary (string)          Exact
details (list)      -->  details (list)            Exact
tldr (string)       -->  tldr (string)             Exact
category (string)   -->  category (string)         Exact
source_url (string) -->  source_url (string)       Exact
```

This analysis confirms the contracts are already perfectly aligned. DESIGN.md documents this alignment explicitly -- it does not need to fix anything.

### 3. Cross-Domain Reuse Demos (Enhancement to DESIGN.md or README)

**Two options for placement:**

| Option | Pro | Con |
|--------|-----|-----|
| In DESIGN.md | Keeps README clean; reuse patterns are architecture-level content | Hiring manager may not read DESIGN.md |
| In README.md | Hiring manager sees reuse immediately | README gets longer, dilutes quick-scan quality |

**Recommendation:** Put worked examples in DESIGN.md, keep the brief reuse table in README as-is. Add a one-liner to README pointing to DESIGN.md for detailed reuse patterns.

**Worked example structure (for DESIGN.md):**

Each reuse demo should show:
1. The non-newsletter use case (what problem)
2. Which primitive(s) it uses
3. What the input looks like
4. What the output looks like
5. What (if anything) would need adaptation

**Three concrete reuse demos to include:**

1. **Sponsor Research Workflow** -- Uses research.md to pull structured competitive data on a prospective advertiser. Input: company name as topic, "sales team" as audience. Output: structured items with key facts about the company's recent moves. Zero modifications to the primitive needed.

2. **Slack Digest Workflow** -- Uses summarize.md to condense a batch of Slack messages into scannable items. Input: structured items extracted from Slack (title = thread subject, key_facts = key messages). Output: TLDR-style summaries. Requires a Slack-to-structured-item adapter upstream, but summarize.md itself works unchanged.

3. **Team Update Document** -- Uses format.md to assemble any categorized content into a consistent document. Input: items with category tags from any source. Output: grouped markdown with headers and separators. Zero modifications needed.

## Component Boundaries (Updated for v1.1)

### What Changes

```
v1 Architecture                          v1.1 Architecture
─────────────────                        ──────────────────
SKILL.md (orchestrator)                  SKILL.md (no changes)
skills/research.md                       skills/research.md (no changes)
skills/summarize.md                      skills/summarize.md (no changes)
skills/format.md                         skills/format.md (no changes)
skills/voice.md                          skills/voice.md (no changes)
README.md                               README.md (minor: add DESIGN.md pointer)
                                         DESIGN.md (NEW)
```

**Total files modified:** 1 (README.md -- one line added)
**Total files created:** 1 (DESIGN.md)
**Total primitives modified:** 0

### Architectural Integrity

v1.1 does not alter the runtime architecture. The skill pipeline (research -> summarize -> format) is unchanged. No new primitives. No new data flows. No contract modifications. This is a documentation-only milestone that makes the existing architecture more visible and defensible.

## Data Flow (Unchanged)

```
Topic + Audience
      |
      v
  research.md ──── WebSearch (3 queries) + WebFetch (user URLs)
      |                 |
      |            Step 5: story-level dedup (already exists)
      |
      v
  [5-8 structured items: title, source_url, date, summary, key_facts]
      |
      v
  summarize.md ──── voice.md reference
      |
      v
  [5-8 TLDR items: headline, summary, details, tldr, category, source_url]
      |
      v
  format.md
      |
      v
  [Complete markdown briefing grouped by category]
      |
      v
  output/{slug}-briefing.md
```

No changes to this flow in v1.1.

## Build Order for v1.1

Given that v1.1 is documentation-focused with no primitive changes, the build order is straightforward:

### Step 1: Verify Existing Implementations (RSRC-04, RSRC-05, ARCH-04)

**What:** Confirm that dedup, multi-query, and contracts are working correctly in the existing primitives. Run the skill on a test topic and verify:
- Three distinct search queries fire (RSRC-05)
- Duplicate stories are merged (RSRC-04)
- Data flows correctly between primitives without loss (ARCH-04)

**Why first:** Before documenting these as "complete," verify they work. If any are broken, fix before documenting.

**Estimated effort:** Small -- read and verify, no writing.

### Step 2: Write DESIGN.md

**What:** Create the architectural rationale document with all sections listed in Integration Point 1 above. Include contract traceability tables and cross-domain reuse worked examples.

**Why second:** This is the primary deliverable. Everything else depends on this being done well.

**Estimated effort:** Medium -- substantive writing, but informed by existing architecture that is well-understood.

**Dependencies:** Step 1 (need verified understanding of what exists).

### Step 3: Update README.md

**What:** Add a single line or short paragraph pointing to DESIGN.md for architectural depth and reuse patterns. Do not restructure README -- it is already portfolio-quality.

**Why third:** Depends on DESIGN.md existing.

**Estimated effort:** Minimal -- 1-2 lines added.

### Step 4: Update REQUIREMENTS.md

**What:** Mark ARCH-04, ARCH-05, RSRC-04, RSRC-05, DOCS-03, DOCS-04 with status and traceability.

**Why last:** All work complete, can now mark requirements accurately.

**Estimated effort:** Minimal.

## Risks and Considerations

### Risk 1: Over-documenting What Already Works

**What could go wrong:** DESIGN.md becomes redundant with README and primitive files, adding bulk without value.
**Prevention:** DESIGN.md must answer WHY questions. If a section answers WHAT or HOW, it belongs in README or the primitive file, not DESIGN.md. Apply this filter during writing.

### Risk 2: Modifying Primitives Unnecessarily

**What could go wrong:** Temptation to "enhance" dedup or multi-query when they already work. Changes risk breaking a working pipeline for a demo project.
**Prevention:** v1.1 scope is documentation. If primitives need changes, that is a separate milestone. The existing implementations satisfy the requirements as written.

### Risk 3: Cross-Domain Reuse Examples Feel Contrived

**What could go wrong:** Worked examples of reuse that are obviously hypothetical undermine the composability argument.
**Prevention:** Keep examples grounded in TLDR's actual business context (sponsor research, Slack digests, team updates). These are real workflows the hiring company runs.

## Confidence Assessment

| Area | Confidence | Reason |
|------|------------|--------|
| Existing implementations satisfy requirements | HIGH | Direct reading of source files confirms dedup, multi-query, and contracts are implemented |
| No primitive changes needed | HIGH | Contract alignment verified field-by-field in this analysis |
| DESIGN.md scope and structure | MEDIUM | Content is clear, but quality depends on execution -- architectural writing is subjective |
| README changes are minimal | HIGH | README is already portfolio-quality; only a DESIGN.md pointer is needed |

## Sources

- Direct analysis of existing codebase files (HIGH confidence -- primary source)
  - `SKILL.md` (73 lines, orchestrator)
  - `skills/research.md` (140 lines, research primitive with dedup and multi-query)
  - `skills/summarize.md` (185 lines, summarize primitive with contracts)
  - `skills/format.md` (145 lines, format primitive with contracts)
  - `skills/voice.md` (47 lines, shared voice reference)
  - `README.md` (88 lines, existing reuse descriptions)
  - `.planning/REQUIREMENTS.md` (v2 requirement definitions)

---
*Architecture research for v1.1 milestone: TLDR Newsletter Briefing Skill*
*Researched: 2026-03-13*
