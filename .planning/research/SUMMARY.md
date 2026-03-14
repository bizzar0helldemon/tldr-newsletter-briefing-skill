# Project Research Summary

**Project:** TLDR Newsletter Briefing Skill — v2.0 Claude Desktop Adaptation
**Domain:** Claude Skill portability — CLI to web UI adaptation for non-technical users
**Researched:** 2026-03-14
**Confidence:** MEDIUM (HIGH on platform mechanics, LOW on specific tool sandbox behavior — see contradiction below)

---

## CRITICAL: Researcher Contradiction on SKILL.md Frontmatter in Desktop

Three researchers (STACK.md, FEATURES.md, ARCHITECTURE.md) claim that **SKILL.md + YAML frontmatter works identically in Claude Desktop via ZIP upload** — same format as Claude Code, same `allowed-tools` behavior, same sub-file references. PITFALLS.md implies the opposite: it flags the risk that Desktop will not parse frontmatter and warns that the Projects approach "requires rewriting SKILL.md as project instructions (no frontmatter support)." This is written as a pitfall to *avoid*, but the language suggests firsthand knowledge that frontmatter does not work in the Projects path — it does not clearly distinguish the Skills ZIP path from the Projects path.

**Reconciliation:** This is not a clean contradiction. PITFALLS.md is warning about a *wrong approach* (using Claude Projects instead of Skills ZIP upload), and the "no frontmatter support" statement applies to Claude Projects, not to Skills ZIP upload. The three researchers confirming frontmatter support are all talking about the Skills ZIP upload path. The conflict dissolves when you separate the two mechanisms:

| Mechanism | Frontmatter | Primitives | Notes |
|-----------|-------------|------------|-------|
| Skills ZIP upload (Customize > Skills) | YES — same SKILL.md standard | YES — sub-files in ZIP | Recommended path. All three researchers agree on this. Official docs cited. |
| Claude Projects (project instructions) | NO — plain text only | RAG-only retrieval | Wrong path for this use case. PITFALLS.md correctly identifies this as the critical failure mode. |

**Verdict: STACK.md and ARCHITECTURE.md are correct that Skills ZIP upload preserves frontmatter.** PITFALLS.md is also correct that frontmatter does not work in Projects. The apparent contradiction is a scope mismatch — different mechanisms described without clear labeling in PITFALLS.md's Pitfall 1.

**Remaining uncertainty:** Whether `allowed-tools` frontmatter is *enforced* in Desktop's sandbox the same way it is in Claude Code, or whether it is merely advisory. The tool availability gap (WebFetch specifically) is real and low-confidence regardless. This must be validated empirically in Phase 1.

---

## Executive Summary

The v2.0 milestone adapts the existing TLDR Newsletter Briefing Skill for Claude Desktop (claude.ai web UI), targeting non-technical TLDR editors who have Claude Pro but have never used the CLI. Research across four areas confirms that claude.ai now supports custom Skills via ZIP upload using the same SKILL.md + YAML frontmatter standard as Claude Code. The existing skill architecture — SKILL.md orchestrator, four composable primitives, three typed data contracts — transfers to Desktop with minimal functional changes. The adaptation proves the composability thesis: one skill, two surfaces, no fork.

The sole functional change is output delivery. CLI execution writes the BriefingDocument to the filesystem via the `Write` tool. Desktop execution must present output as an Artifact (the web UI's document panel) because the filesystem is not user-accessible. This is a one-instruction change in the orchestrator. All primitives and data contracts remain unchanged. The most significant non-trivial work is documentation: a step-by-step setup guide for non-technical users, a Desktop-generated example output, and a README update.

The primary risk category is tool sandbox behavior in Desktop. WebFetch (used by the research primitive for URL ingestion and snippet enrichment) is documented as a Claude Code tool and its availability in Desktop's skill sandbox is unconfirmed. Web search is available on paid plans but will silently degrade to hallucinated output if disabled or on a free tier — the skill must proactively guard against this. Neither of these risks blocks the adaptation strategy; they require empirical validation during Phase 1 before any code changes are made. The wrong alternative path — converting the skill to a Claude Project with project instructions and knowledge files — must be explicitly rejected. It would require rewriting the orchestrator, introduce unreliable RAG retrieval for primitives, and destroy the composability proof that is the portfolio's core argument.

---

## Key Findings

### Recommended Stack

See full detail: `.planning/research/STACK.md`

The v2.0 adaptation introduces zero new dependencies. The existing stack (Claude's native capabilities: WebSearch, WebFetch, Read, Write, Artifacts) covers all requirements on both surfaces. The delivery mechanism changes from CLI-local to ZIP upload, but the skill files are identical.

**Core technologies:**
- **Claude.ai Skills (ZIP upload):** Desktop delivery surface — accepts the same SKILL.md + frontmatter as Claude Code via Customize > Skills. Available on all plans; web search requires Pro or higher.
- **SKILL.md + YAML frontmatter:** Shared orchestrator format — the Agent Skills standard that both Claude Code and Claude Desktop consume. This is the portability foundation.
- **Artifacts:** Desktop output delivery — replaces `Write` to filesystem. Markdown renders natively as a viewable, copyable, downloadable document panel.

**Critical version/plan requirement:** Web search requires Claude Pro ($20/mo) or higher. Free-tier users will experience silent research degradation. This must be stated in prerequisites, not buried in documentation.

### Expected Features

See full detail: `.planning/research/FEATURES.md`

**Must have (table stakes — milestone is empty without these):**
- ZIP-packaged skill — existing files repackaged for Desktop upload, no content changes
- Artifact-based output — one instruction change; BriefingDocument presented as document panel, not chat wall
- Web search prerequisite documented — clear Pro+ requirement prevents silent hallucination failure
- Code execution enabled — prerequisite for Skills to activate; must be Step 1 of setup guide
- Setup guide — non-technical user can install from scratch; high portfolio signal for UX empathy

**Should have (differentiators for the portfolio piece):**
- Desktop conversation example — proves the skill works without requiring the reviewer to install it
- README Desktop section — parallel to existing CLI Quick Start; shows dual-surface design intent
- DESIGN.md dual-surface note — documents the architectural achievement explicitly
- Single skill, dual surface — the composability proof delivered through documentation, not code

**Defer:**
- Conditional output routing (detect environment, route automatically) — nice but not essential if Artifact output satisfies Desktop users. CLI users already have working flow.
- MCP server integration — future extension; scope creep for v2.0
- Multi-step approval workflow — over-engineering for target user (non-technical editors want one prompt, one briefing)

### Architecture Approach

See full detail: `.planning/research/ARCHITECTURE.md`

The existing SKILL.md architecture is already structured for the Agent Skills standard, which is the same standard claude.ai uses for Skills ZIP upload. There is no separate Desktop orchestrator. The `desktop/` directory added in v2.0 contains only setup documentation and packaging instructions — not a fork of the skill logic. The pipeline (research → summarize → format, with ResearchItem[], TLDRItem[], BriefingDocument contracts) is identical across both surfaces. Only the terminal output step differs.

**Major components:**
1. **SKILL.md (orchestrator)** — unchanged except output section adds Artifact instruction alongside existing Write instruction
2. **skills/research.md** — unchanged; WebFetch reference may need rewording to tool-agnostic language if Desktop sandbox confirms WebFetch unavailability
3. **skills/summarize.md + skills/voice.md + skills/format.md** — unchanged
4. **desktop/SETUP_GUIDE.md** — new; step-by-step Desktop installation for non-technical users
5. **examples/desktop-conversation.md** — new; real Desktop session capture proving end-to-end function

**ZIP package structure:**
```
newsletter-briefing.zip
  newsletter-briefing/          <- wrapping folder required; loose files at root will fail
    SKILL.md
    skills/
      research.md
      summarize.md
      format.md
      voice.md
```
Only skill-execution files. No README, DESIGN.md, .planning/, .git/, or examples/.

### Critical Pitfalls

See full detail: `.planning/research/PITFALLS.md`

1. **Using Claude Projects instead of Skills ZIP upload** — Requires rewriting the orchestrator as plain-text project instructions (no frontmatter), subjects primitives to unreliable RAG retrieval, destroys the composability proof. Prevention: use Customize > Skills > Upload ZIP, not the Projects feature.

2. **Web search silently degrading on free/disabled plans** — Research primitive falls back to training-data hallucination with no warning to the user. Consequences are invisible to a non-technical editor. Prevention: add explicit "you MUST use web search — if unavailable, tell the user" instruction in SKILL.md; document Pro+ requirement prominently.

3. **WebFetch unavailable in Desktop sandbox** — The research primitive references WebFetch explicitly for user-provided URL ingestion and snippet enrichment. If the tool name does not resolve in Desktop, Step 2 of the pipeline fails silently. Prevention: validate in Phase 1; if needed, reword instructions to tool-agnostic language ("read this URL") rather than "call WebFetch."

4. **Wrong ZIP structure (loose files at root)** — `newsletter-briefing.zip > SKILL.md` instead of `newsletter-briefing.zip > newsletter-briefing/ > SKILL.md`. Skill parser expects a wrapping folder. Prevention: document exact `zip -r` command in SETUP_GUIDE.md; test the upload before publishing the guide.

5. **Claiming Desktop support without proving it** — README says "works in Claude Desktop" with no Desktop-generated example, no setup guide, no verification date. Prevention: generate example output from a real Desktop session; include "Verified on Claude Pro, March 2026" in docs.

---

## Implications for Roadmap

Based on combined research, a 4-phase structure is recommended. The phases are ordered by dependency, not by effort. The total adaptation scope is small — the ordering matters more than the work volume.

### Phase 1: Validation

**Rationale:** Upload the existing skill to claude.ai and run the full pipeline before changing anything. This is a prerequisite gate. If the skill works end-to-end as-is, phases 2 and 3 shrink dramatically. If there are tool availability failures (WebFetch, Write), the changes needed become clear before implementation begins.
**Delivers:** Empirical confirmation of Desktop behavior — which tools work, how output renders, whether description-based invocation activates reliably
**Addresses:** Confirms ZIP structure correctness, code execution requirement, web search availability, WebFetch status
**Avoids:** Pitfalls 1 (wrong approach), 3 (WebFetch assumption), 4 (ZIP structure), 10 (code execution)
**Research flag:** No additional research needed. Empirical testing only. Upload and observe.

### Phase 2: Output Adaptation

**Rationale:** Once validation establishes what actually needs changing, adapt the output section. The core change is small: instruct SKILL.md to present the BriefingDocument as an Artifact. If validation reveals WebFetch is unavailable, also reword research.md to use tool-agnostic language. Keep changes minimal — the composability proof depends on the adaptation being visibly small.
**Delivers:** End-to-end Desktop pipeline with Artifact output; any tool-name fixes identified in Phase 1
**Addresses:** Artifact-based output (table stakes), conditional output routing (optional differentiator)
**Avoids:** Pitfalls 5 (wall of text), 8 (over-engineering), 9 (non-skill files in ZIP)
**Research flag:** No research needed. Standard Artifact output pattern.

### Phase 3: Non-Technical UX

**Rationale:** With the functional adaptation complete, optimize for the target user: a TLDR editorial teammate who has Claude Pro but has never uploaded a skill. Description tuning ensures auto-invocation works with natural language. The setup guide is the highest-portfolio-value deliverable of this phase — it demonstrates UX empathy directly.
**Delivers:** SETUP_GUIDE.md (step-by-step Desktop installation), description refinement, example prompts
**Addresses:** Guided first-run experience, non-technical invocation, web search prerequisite documentation
**Avoids:** Pitfall 6 (user does not know what to say), Pitfall 2 (undocumented web search requirement)
**Research flag:** May need empirical testing of description matching with varied phrasings. Not researchable in advance — test with real prompts.

### Phase 4: Documentation and Polish

**Rationale:** Documentation last because it documents what was built. The Desktop example output, README update, and DESIGN.md note depend on having a working, tested Desktop installation.
**Delivers:** `examples/desktop-conversation.md` (real Desktop session), README Desktop section, DESIGN.md dual-surface architecture note
**Addresses:** Proves Desktop support with evidence rather than claims
**Avoids:** Pitfall 7 (unproven Desktop claims)
**Research flag:** No research needed. Pure documentation.

### Phase Ordering Rationale

- **Validation must be Phase 1.** It is the only phase that can change the scope of all subsequent phases. Building before validating is the root cause of most adaptation failures.
- **Output adaptation before UX** because the setup guide must document the actual user experience, which depends on Artifact output being in place.
- **Documentation last** because it can only accurately represent a completed, tested system.
- **The small total scope is intentional.** If phases 2 and 3 together produce more new content than the original skill contains, scope has drifted. The point is minimal adaptation, maximal proof of composability.

### Research Flags

Phases needing empirical testing (not researchable in advance):
- **Phase 1:** WebFetch availability, Write tool behavior, description matching sensitivity — must be tested live
- **Phase 3:** Auto-invocation with non-technical phrasings — test with real varied prompts

Phases with standard patterns (skip research):
- **Phase 2:** Artifact output is a documented, standard Desktop capability
- **Phase 4:** README and documentation updates — no unknowns

---

## Confidence Assessment

| Area | Confidence | Notes |
|------|------------|-------|
| Stack | HIGH | Skills ZIP upload confirmed via official Anthropic Help Center docs. Zero new dependencies. |
| Features | HIGH | Table stakes and differentiators derived directly from official Skills documentation and codebase analysis. Clear scope. |
| Architecture | HIGH | Agent Skills standard shared between Claude Code and Desktop confirmed via official docs. Sub-file references in ZIP confirmed. Single-skill dual-surface approach is sound. |
| Pitfalls | MEDIUM | Critical pitfalls (wrong approach, web search degradation) well-documented and actionable. Tool sandbox behavior (WebFetch, Write in Desktop) is LOW confidence — not documented for Desktop, requires empirical validation. |

**Overall confidence: MEDIUM-HIGH**

The platform mechanics (ZIP upload, frontmatter support, Artifact output) are HIGH confidence. The tool-level sandbox behavior is LOW confidence and is the primary risk. This is an acceptable distribution: the unknowns are bounded, testable in Phase 1, and do not block the overall strategy.

### Gaps to Address

- **WebFetch in Desktop sandbox:** Undocumented. Must test in Phase 1. If unavailable, reword research.md instructions to tool-agnostic language. Low effort fix if needed.
- **`allowed-tools` enforcement in Desktop:** Confirmed to be parsed; unclear whether Desktop enforces pre-approval or treats it as advisory. Test during Phase 1 validation.
- **Write tool routing in Desktop:** May produce Artifacts automatically, or may be unavailable. Determines whether Phase 2 output adaptation is one line or slightly more complex.
- **Description matching sensitivity:** How precisely Desktop matches user messages to skill descriptions is undocumented. Test with at least five varied natural-language phrasings during Phase 3.
- **Rate limiting at scale:** The full pipeline (5+ web searches, summarize, format) is token-intensive. Non-technical users on Pro may hit limits after 2-3 briefings per day. Document, do not attempt to solve.

---

## Sources

### Primary (HIGH confidence)
- [How to create custom Skills - Claude Help Center](https://support.claude.com/en/articles/12512198-how-to-create-custom-skills) — ZIP structure, wrapping folder requirement, upload process, frontmatter support
- [Use Skills in Claude - Claude Help Center](https://support.claude.com/en/articles/12512180-use-skills-in-claude) — Platform support (claude.ai confirmed), auto-invocation mechanism, code execution requirement
- [Extend Claude with skills - Claude Code Docs](https://code.claude.com/docs/en/skills) — Full SKILL.md specification, allowed-tools, sub-file references, Agent Skills standard

### Secondary (MEDIUM confidence)
- [Enabling and using web search - Claude Help Center](https://support.claude.com/en/articles/10684626-enabling-and-using-web-search) — Plan availability for web search
- [What are artifacts? - Claude Help Center](https://support.claude.com/en/articles/9487310-what-are-artifacts-and-how-do-i-use-them) — Artifact capabilities, document panel behavior
- Direct codebase analysis (SKILL.md, skills/*.md, DESIGN.md) — architecture portability assessment

### Tertiary (LOW confidence — needs validation)
- WebFetch availability in Desktop skill sandbox — not documented; inferred from Claude Code docs
- Write tool behavior in Desktop skill sandbox — may route to Artifacts or be unavailable
- Exact auto-invocation matching thresholds — behavior undocumented, needs empirical testing

---

*Research completed: 2026-03-14*
*Ready for roadmap: yes*
